From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitvcs: 0.16 -> 0.17.1
Date: Wed, 28 Feb 2018 03:32:08 +0000
Message-ID: <35987.c369110128@nixpkgs.nixlore.dev>
In-Reply-To: <35987@nixpkgs.nixlore.dev>
References: <35987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35987#issuecomment-369110128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35987&attempt_id=c0b12528-0c39-4319-a1ef-0fb23fecbc3c)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/9ywl856gxvav8j93ggk0jy4isclimhk3-rabbitvcs-0.17.1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9ywl856gxvav8j93ggk0jy4isclimhk3-rabbitvcs-0.17.1/lib 
patching script interpreter paths in /nix/store/9ywl856gxvav8j93ggk0jy4isclimhk3-rabbitvcs-0.17.1
checking for references to /tmp/nix-build-rabbitvcs-0.17.1.drv-0 in /nix/store/9ywl856gxvav8j93ggk0jy4isclimhk3-rabbitvcs-0.17.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/ydjhnhviqaw99n037n0pvgi78zrzlg94-rabbitvcs-0.17.1-cli
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ydjhnhviqaw99n037n0pvgi78zrzlg94-rabbitvcs-0.17.1-cli/bin 
patching script interpreter paths in /nix/store/ydjhnhviqaw99n037n0pvgi78zrzlg94-rabbitvcs-0.17.1-cli
checking for references to /tmp/nix-build-rabbitvcs-0.17.1.drv-0 in /nix/store/ydjhnhviqaw99n037n0pvgi78zrzlg94-rabbitvcs-0.17.1-cli...
```
