#!/bin/bash
# SML CameraCRTL - Clean Debian Builder (ZIP Version)
# Developed by Sergio Melas - 2026
set -e

echo " "
echo " ##################################################################"
echo " #                                                                #"
echo " #                        SML CameraCRTL                          #"
echo " #            Cameractrls Builder V1.3 - ZIP Integration          #"
echo " #                                                                #"
echo " ##################################################################"
echo " "

PKG_NAME="cameractrls"
VERSION="1.0"
MAINTAINER="Sergio Melas <sergiomelas@gmail.com>"
BASE_DIR="$(pwd)"
BUILD_DIR="${BASE_DIR}/build_tmp"
ZIP_FILE="${BASE_DIR}/cameractrls.zip"

# 1. Verification
if [ ! -f "$ZIP_FILE" ]; then
    echo "ERROR: cameractrls.zip not found in current folder!"
    exit 1
fi

# 2. Setup Structure
echo "Preparing build structure..."
rm -rf "${BUILD_DIR}"
mkdir -p "${BUILD_DIR}/DEBIAN"
mkdir -p "${BUILD_DIR}/usr/bin"
mkdir -p "${BUILD_DIR}/usr/share/${PKG_NAME}"
mkdir -p "${BUILD_DIR}/usr/share/applications"
mkdir -p "${BUILD_DIR}/usr/share/icons"

# 3. Control File (Dependencies)
cat <<EOF > "${BUILD_DIR}/DEBIAN/control"
Package: ${PKG_NAME}
Version: ${VERSION}
Section: utils
Priority: optional
Architecture: all
Maintainer: ${MAINTAINER}
Depends: python3, python3-gi, libturbojpeg0
Description: Camera Controls for Linux (GTK)
 Standardized Debian package for the soyersoyer camera tool.
EOF

# 4. Post-Install Script
cat <<EOF > "${BUILD_DIR}/DEBIAN/postinst"
#!/bin/bash
chmod +x /usr/share/${PKG_NAME}/*.py
ln -sf /usr/share/${PKG_NAME}/cameractrlsgtk.py /usr/bin/cameractrls
update-desktop-database -q
exit 0
EOF
chmod 755 "${BUILD_DIR}/DEBIAN/postinst"

# 5. Extraction Logic
echo "Extracting source from ZIP..."
TEMP_EXTRACT="${BASE_DIR}/.tmp_extract"
mkdir -p "$TEMP_EXTRACT"
unzip -q "$ZIP_FILE" -d "$TEMP_EXTRACT"

# Check if zip contains a subfolder or raw files
if [ -d "$TEMP_EXTRACT/cameractrls" ]; then
    cp -r "$TEMP_EXTRACT/cameractrls/." "${BUILD_DIR}/usr/share/${PKG_NAME}/"
else
    cp -r "$TEMP_EXTRACT/." "${BUILD_DIR}/usr/share/${PKG_NAME}/"
fi

# 6. Integrate Payload
echo "Integrating Payload..."
if [ -d "${BASE_DIR}/payload" ]; then
    cp "${BASE_DIR}/payload/cameractrls.png" "${BUILD_DIR}/usr/share/icons/"
    cp "${BASE_DIR}/payload/cameractrls.desktop" "${BUILD_DIR}/usr/share/applications/"
else
    echo "WARNING: Payload folder not found. Desktop entry may be missing."
fi

# 7. Build .deb
echo "Building Debian Package..."
chmod -R 755 "${BUILD_DIR}/usr"
sudo chown -R root:root "${BUILD_DIR}"
sudo dpkg-deb --build "${BUILD_DIR}" "${BASE_DIR}/${PKG_NAME}_${VERSION}_all.deb"

# 8. Final Cleanup (Remove the "crap")
echo "Cleaning up build artifacts..."
sudo rm -rf "${BUILD_DIR}"
rm -rf "$TEMP_EXTRACT"

echo "------------------------------------------------------"
echo "           SUCCESS: Clean build finished."
echo "           Generated: ${PKG_NAME}_${VERSION}_all.deb"
echo "------------------------------------------------------"
