From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lastpass-cli: 1.3.0 -> 1.3.1
Date: Sat, 19 May 2018 16:17:59 +0000
Message-ID: <40734.c390415490@nixpkgs.nixlore.dev>
In-Reply-To: <40734@nixpkgs.nixlore.dev>
References: <40734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40734#issuecomment-390415490
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40734&attempt_id=6c6ad7ae-df3c-4dab-91ef-553739a6e359)

Attempted: lastpass-cli

Partial log (click to expand)
```
install: creating directory '/nix/store/s0zyjwy5ww25vjk9hxxkjpa0n83m77a3-lastpass-cli-1.3.1/share/man'
install: creating directory '/nix/store/s0zyjwy5ww25vjk9hxxkjpa0n83m77a3-lastpass-cli-1.3.1/share/man/man1'
'/tmp/nix-build-lastpass-cli-1.3.1.drv-0/source/build/lpass.1' -> '/nix/store/s0zyjwy5ww25vjk9hxxkjpa0n83m77a3-lastpass-cli-1.3.1/share/man/man1/lpass.1'
[100%] Built target install-doc
post-installation fixup
gzipping man pages under /nix/store/s0zyjwy5ww25vjk9hxxkjpa0n83m77a3-lastpass-cli-1.3.1/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/s0zyjwy5ww25vjk9hxxkjpa0n83m77a3-lastpass-cli-1.3.1/bin
patching script interpreter paths in /nix/store/s0zyjwy5ww25vjk9hxxkjpa0n83m77a3-lastpass-cli-1.3.1
/nix/store/s0zyjwy5ww25vjk9hxxkjpa0n83m77a3-lastpass-cli-1.3.1
```
