From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srtp: 1.5.4 -> 2.1.0
Date: Tue, 20 Mar 2018 20:21:44 +0000
Message-ID: <37483.c374743180@nixpkgs.nixlore.dev>
In-Reply-To: <37483@nixpkgs.nixlore.dev>
References: <37483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37483#issuecomment-374743180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37483&attempt_id=b23f5977-5329-41b6-8a64-3ec6fa38fc6a)

Attempted: srtp

Partial log (click to expand)
```
/nix/store/5jgz64sjgr8cvlccczc8vfb0dyyj3cka-coreutils-8.29/bin/install -c -d /nix/store/c1yni13qn9d3kncv8ci4i28k9nn43w6i-libsrtp-2.1.0/lib/pkgconfig
cp ./libsrtp2.pc /nix/store/c1yni13qn9d3kncv8ci4i28k9nn43w6i-libsrtp-2.1.0/lib/pkgconfig/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c1yni13qn9d3kncv8ci4i28k9nn43w6i-libsrtp-2.1.0
shrinking /nix/store/c1yni13qn9d3kncv8ci4i28k9nn43w6i-libsrtp-2.1.0/lib/libsrtp2.so.1
strip is /nix/store/ijmisi52n5wbwybg5ldysa6af01zy5dl-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c1yni13qn9d3kncv8ci4i28k9nn43w6i-libsrtp-2.1.0/lib
patching script interpreter paths in /nix/store/c1yni13qn9d3kncv8ci4i28k9nn43w6i-libsrtp-2.1.0
checking for references to /build in /nix/store/c1yni13qn9d3kncv8ci4i28k9nn43w6i-libsrtp-2.1.0...
/nix/store/c1yni13qn9d3kncv8ci4i28k9nn43w6i-libsrtp-2.1.0
```
