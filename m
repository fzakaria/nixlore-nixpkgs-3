From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Remove uses of libOnly
Date: Mon, 30 Apr 2018 00:47:00 +0000
Message-ID: <39683.c385295523@nixpkgs.nixlore.dev>
In-Reply-To: <39683@nixpkgs.nixlore.dev>
References: <39683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39683#issuecomment-385295523
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39683&attempt_id=1953a027-824e-4e86-85e1-45a60b6e81bf)

Attempted: krb5, libkrb5, pulseaudio

Partial log (click to expand)
```
/nix/store/51722z52v6mawpxvxagclrv9srl7blf9-pulseaudio-11.1/lib/pulse-11.1/modules/libprotocol-http.dylib: fixing dylib
/nix/store/51722z52v6mawpxvxagclrv9srl7blf9-pulseaudio-11.1/lib/pulse-11.1/modules/libprotocol-native.dylib: fixing dylib
/nix/store/51722z52v6mawpxvxagclrv9srl7blf9-pulseaudio-11.1/lib/pulse-11.1/modules/libprotocol-simple.dylib: fixing dylib
/nix/store/51722z52v6mawpxvxagclrv9srl7blf9-pulseaudio-11.1/lib/pulse-11.1/modules/librtp.dylib: fixing dylib
/nix/store/51722z52v6mawpxvxagclrv9srl7blf9-pulseaudio-11.1/lib/pulseaudio/libpulsecommon-11.1.dylib: fixing dylib
/nix/store/51722z52v6mawpxvxagclrv9srl7blf9-pulseaudio-11.1/lib/pulseaudio/libpulsecore-11.1.dylib: fixing dylib
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vbhj3x9sika75w0vgz5xqq9pmq5f6ifc-pulseaudio-11.1-dev/lib
patching script interpreter paths in /nix/store/vbhj3x9sika75w0vgz5xqq9pmq5f6ifc-pulseaudio-11.1-dev
error: build of '/nix/store/adacsch7b2afxbr5q7nvnsjk13xd88vp-krb5-1.15.2.drv', '/nix/store/y7hi7jrxp1xszj72zm85i9b875ynprf8-krb5-1.15.2.drv' failed
```
