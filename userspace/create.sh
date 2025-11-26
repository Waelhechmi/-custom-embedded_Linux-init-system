arm-linux-gnueabi-g++ -static -o main main.cpp 

mkdir -p initramfs/

cp main initramfs/init

cd initramfs   || exit 

find . | cpio -o -H newc | gzip > ../initramfs.cpio.gz
cd .. 