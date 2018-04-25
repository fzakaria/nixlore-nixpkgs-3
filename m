From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sacrifice: fix runtime on darwin
Date: Wed, 25 Apr 2018 19:18:44 +0000
Message-ID: <39503.c384403500@nixpkgs.nixlore.dev>
In-Reply-To: <39503@nixpkgs.nixlore.dev>
References: <39503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39503#issuecomment-384403500
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39503&attempt_id=1aba9c9f-fa65-47e1-8ed4-cfe8350854de)

Attempted: sacrifice

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-sacrifice-1.0.0.drv-0/Sacrifice-1.0.0'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-sacrifice-1.0.0.drv-0/Sacrifice-1.0.0'
make[1]: Leaving directory '/private/tmp/nix-build-sacrifice-1.0.0.drv-0/Sacrifice-1.0.0'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vj9swj39jn82jn08sxdsibmvg2yfdgg5-sacrifice-1.0.0/lib  /nix/store/vj9swj39jn82jn08sxdsibmvg2yfdgg5-sacrifice-1.0.0/bin
patching script interpreter paths in /nix/store/vj9swj39jn82jn08sxdsibmvg2yfdgg5-sacrifice-1.0.0
/nix/store/vj9swj39jn82jn08sxdsibmvg2yfdgg5-sacrifice-1.0.0
```
