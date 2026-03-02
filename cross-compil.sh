
#build-esential
apt download build-essential
dpkg -x ./build-essential* .
rm ./build-essential*

#bison
apt download bison
dpkg -x ./bison* .
rm ./bison*

#flex
apt download flex
dpkg -x ./flex* .
rm ./flex* .

#GMP
apt download libgmp-dev
dpkg -x ./libgmp* .
rm ./libgmp*

#MPC
apt download libmpc-dev
dpkg -x ./libmpc* .
rm ./libmpc*

#MPFR
apt download libmpfr-dev
dpkg -x ./libmpfr* .
rm ./libmpfr*

#Texinfo
apt download texinfo
dpkg -x ./texinfo* .
rm ./texinfo*

#export COMPIL_DIR="/sgoinfre/cjozefzo/cross_compil"
#export PATH="$HOME$COMPIL_DIR/usr/bin:$PATH"
export PREFIX="$HOME$COMPIL_DIR/opt/cross" #$HOME/sgoinfre/cjozefzo/cross_compil/opt/cross
export TARGET=i386-elf
export PATH=$PREFIX/bin:$PATH

#install gcc version and binutils
BINUTILS_LINK=https://ftp.gnu.org/gnu/binutils/binutils-2.45.tar.xz
GCC_LINK=https://ftp.gnu.org/gnu/gcc/gcc-15.1.0/gcc-15.1.0.tar.xz
BINUTILS=binutils-2.45.tar.xz
GCC=gcc-15.1.0.tar.xz

wget $BINUTILS_LINK
tar xvf $BINUTILS
wget $GCC_LINK
tar xvf $GCC
rm $GCC
rm $BINUTILS

#building the cross compiler
GCC_VERSION=gcc-15.1.0

cd $HOME/src

mkdir build-binutils
cd build-binutils
../binutils-x.y.z/configure --target=$TARGET --prefix="$PREFIX" --with-sysroot --disable-nls --disable-werror
make
make install

cd $HOME/src

mkdir build-gcc
cd build-gcc
#need to move the lib directly into /usr/lib before executing this because it does not enter in x86_64
../$GCC_VERSION/configure --target=$TARGET --prefix="$PREFIX" --disable-nls --enable-languages=c,c++ --without-headers --disable-hosted-libstdcxx --with-gmp=$HOME$COMPIL_DIR/cross_compil/usr/ --with-mpfr=$HOME$COMPIL_DIR/usr --with-mpc=$HOME$COMPIL_DIR/usr
