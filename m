From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srtp: 1.5.4 -> 2.1.0
Date: Tue, 20 Mar 2018 19:46:03 +0000
Message-ID: <37483.c374732207@nixpkgs.nixlore.dev>
In-Reply-To: <37483@nixpkgs.nixlore.dev>
References: <37483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37483#issuecomment-374732207
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37483&attempt_id=a4934fe6-a8c8-495b-a9f3-d83dfbcc5441)

Attempted: srtp

Partial log (click to expand)
```
/nix/store/c8bwnx988ckbw2igggv41s1mbd0v743m-coreutils-8.29/bin/install -c -d /nix/store/1jighxx4pbd7f09m0s1jmpknn8vz6k4r-libsrtp-2.1.0/lib/pkgconfig
cp ./libsrtp2.pc /nix/store/1jighxx4pbd7f09m0s1jmpknn8vz6k4r-libsrtp-2.1.0/lib/pkgconfig/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1jighxx4pbd7f09m0s1jmpknn8vz6k4r-libsrtp-2.1.0
shrinking /nix/store/1jighxx4pbd7f09m0s1jmpknn8vz6k4r-libsrtp-2.1.0/lib/libsrtp2.so.1
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1jighxx4pbd7f09m0s1jmpknn8vz6k4r-libsrtp-2.1.0/lib
patching script interpreter paths in /nix/store/1jighxx4pbd7f09m0s1jmpknn8vz6k4r-libsrtp-2.1.0
checking for references to /build in /nix/store/1jighxx4pbd7f09m0s1jmpknn8vz6k4r-libsrtp-2.1.0...
/nix/store/1jighxx4pbd7f09m0s1jmpknn8vz6k4r-libsrtp-2.1.0
```
