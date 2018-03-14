From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itstool: 2.0.2 -> 2.0.4
Date: Wed, 14 Mar 2018 21:58:22 +0000
Message-ID: <37028.c373188765@nixpkgs.nixlore.dev>
In-Reply-To: <37028@nixpkgs.nixlore.dev>
References: <37028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37028#issuecomment-373188765
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37028&attempt_id=0278be76-5c2b-403b-86f7-19459a7f65d4)

Attempted: itstool

Partial log (click to expand)
```
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/7k6gy9f91532mm8ac983qxwnhsaf6ciw-itstool-2.0.4/share/man/man1'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 itstool.1 '/nix/store/7k6gy9f91532mm8ac983qxwnhsaf6ciw-itstool-2.0.4/share/man/man1'
make[2]: Leaving directory '/private/tmp/nix-build-itstool-2.0.4.drv-0/itstool-2.0.4'
make[1]: Leaving directory '/private/tmp/nix-build-itstool-2.0.4.drv-0/itstool-2.0.4'
post-installation fixup
gzipping man pages under /nix/store/7k6gy9f91532mm8ac983qxwnhsaf6ciw-itstool-2.0.4/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7k6gy9f91532mm8ac983qxwnhsaf6ciw-itstool-2.0.4/bin
patching script interpreter paths in /nix/store/7k6gy9f91532mm8ac983qxwnhsaf6ciw-itstool-2.0.4
/nix/store/7k6gy9f91532mm8ac983qxwnhsaf6ciw-itstool-2.0.4
```
