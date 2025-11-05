# Device manifest
mkdir -p .repo/local_manifests
curl -L -o .repo/local_manifests/yaap.xml https://raw.githubusercontent.com/cordbase/local_manifest/mi/pos.xml

# Init Rom Manifest
repo init -u https://github.com/PixelOS-AOSP/android_manifest.git -b sixteen --git-lfs

# Sync the repositories  
/opt/crave/resync.sh 

# set username
git config --global user.name "cordbase"
git config --global user.email "cordbase@users.noreply.github.com"

# Set up build environment
source build/envsetup.sh

# Variables
export TZ=Asia/Kolkata
export BUILD_USERNAME=Himanshu
export BUILD_HOSTNAME=crave

# clean Build
make installclean

# Lunch & Build
lunch aosp_pipa-user && mka bacon
