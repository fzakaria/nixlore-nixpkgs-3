From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: 2.9.4 -> 2.9.6
Date: Mon, 30 Apr 2018 19:17:28 +0000
Message-ID: <39744.c385500545@nixpkgs.nixlore.dev>
In-Reply-To: <39744@nixpkgs.nixlore.dev>
References: <39744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39744#issuecomment-385500545
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39744&attempt_id=9d568046-7ae7-4576-bd2a-4a137d80e60b)

Attempted: nano

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-nano-2.9.6.drv-0/nano-2.9.6'
make[1]: Leaving directory '/private/tmp/nix-build-nano-2.9.6.drv-0/nano-2.9.6'
post-installation fixup
gzipping man pages under /nix/store/k7d7smzyqgz93fl6xm52j7p9m3fg3kdf-nano-2.9.6/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/k7d7smzyqgz93fl6xm52j7p9m3fg3kdf-nano-2.9.6/bin
patching script interpreter paths in /nix/store/k7d7smzyqgz93fl6xm52j7p9m3fg3kdf-nano-2.9.6
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/dblpgzqg1h9n7hjbsdrs6yikvbg5dvkn-nano-2.9.6-info
```
