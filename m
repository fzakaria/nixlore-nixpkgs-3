From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstl: init at 0.9.3
Date: Thu, 19 Apr 2018 16:59:10 +0000
Message-ID: <38970.c382808193@nixpkgs.nixlore.dev>
In-Reply-To: <38970@nixpkgs.nixlore.dev>
References: <38970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38970#issuecomment-382808193
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38970&attempt_id=b35c26bc-0b03-4772-8fce-26275457db4b)

Attempted: fstl

Partial log (click to expand)
```
clang++ -stdlib=libc++ -o fstl.app/Contents/MacOS/fstl app.o main.o canvas.o mesh.o glmesh.o loader.o window.o backdrop.o qrc_qt.o qrc_gl.o moc_app.o moc_canvas.o moc_loader.o moc_window.o   -F/nix/store/2c5qgdz33bbynwwi7dbvmxhsjkbf8yff-qtbase-5.10.1/lib -framework QtOpenGL -F/lib -framework QtWidgets -framework QtGui -framework QtCore -framework DiskArbitration -framework IOKit -framework OpenGL -framework AGL
ld: warning: directory not found for option '-F/lib'
installing
install flags: install SHELL=/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash
make: Nothing to be done for 'install'.
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/hrg1g71ri73n0r15sz8mv1rcfci3xw9q-fstl-0.9.3
postPatchMkspecs
/nix/store/hrg1g71ri73n0r15sz8mv1rcfci3xw9q-fstl-0.9.3
```
