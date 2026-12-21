#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"
VERSION="$(sed -n 's/^VERSION = "\([^"]*\)"/\1/p' "$ROOT_DIR/dinstall.py")"
if [[ -z "$VERSION" ]]; then
    echo "Could not read version from dinstall.py" >&2
    exit 1
fi
SPEC_VERSION="$(awk '$1 == "Version:" {print $2; exit}' "$ROOT_DIR/packaging/rpm/dinstall.spec")"
if [[ "$VERSION" != "$SPEC_VERSION" ]]; then
    echo "Version mismatch: dinstall.py=$VERSION, dinstall.spec=$SPEC_VERSION" >&2
    exit 1
fi
if ! command -v rpmbuild >/dev/null 2>&1; then
    echo "rpmbuild is required to build the Fedora package." >&2
    exit 1
fi

BUILD_DIR="$(mktemp -d)"
trap 'rm -rf "$BUILD_DIR"' EXIT
TOPDIR="$BUILD_DIR/rpmbuild"
mkdir -p "$TOPDIR"/{BUILD,BUILDROOT,RPMS,SOURCES,SPECS,SRPMS}
tar -czf "$TOPDIR/SOURCES/dinstall-$VERSION.tar.gz" \
    --transform="s|^|dinstall-$VERSION/|" -C "$ROOT_DIR" \
    dinstall.py detect.py package_manager.py gui.py setup_wizard.py \
    system_integration.py updater.py bundles.json catalog.json README.md \
    CHANGELOG.md LICENSE packaging/dinstall-wrapper packaging/dinstall.desktop \
    packaging/dinstall.svg
cp "$ROOT_DIR/packaging/rpm/dinstall.spec" "$TOPDIR/SPECS/"
rpmbuild -ba "$TOPDIR/SPECS/dinstall.spec" \
    --define "_topdir $TOPDIR"
mkdir -p "$ROOT_DIR/dist"
cp "$TOPDIR"/RPMS/noarch/*.rpm "$ROOT_DIR/dist/"
echo "Built Fedora RPM in $ROOT_DIR/dist"
