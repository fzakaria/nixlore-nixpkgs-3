From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.2.70.0 -> 3.3.0.0
Date: Thu, 08 Mar 2018 15:05:39 +0000
Message-ID: <36516.c371514016@nixpkgs.nixlore.dev>
In-Reply-To: <36516@nixpkgs.nixlore.dev>
References: <36516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36516#issuecomment-371514016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36516&attempt_id=4a4419dc-8b38-441f-8959-fc18e1cf93d2)

Partial log (click to expand)
```
glibPreInstallPhase
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nnp01d2wwym58qqvw6kigskycdqch47x-emby-3.3.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nnp01d2wwym58qqvw6kigskycdqch47x-emby-3.3.0.0/bin 
patching script interpreter paths in /nix/store/nnp01d2wwym58qqvw6kigskycdqch47x-emby-3.3.0.0
checking for references to /tmp/nix-build-emby-3.3.0.0.drv-0 in /nix/store/nnp01d2wwym58qqvw6kigskycdqch47x-emby-3.3.0.0...
/nix/store/nnp01d2wwym58qqvw6kigskycdqch47x-emby-3.3.0.0
```
