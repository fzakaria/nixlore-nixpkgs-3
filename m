From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] par2cmdline: 0.7.3 -> 0.8.0
Date: Wed, 28 Feb 2018 02:48:25 +0000
Message-ID: <35951.c369103215@nixpkgs.nixlore.dev>
In-Reply-To: <35951@nixpkgs.nixlore.dev>
References: <35951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35951#issuecomment-369103215
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35951&attempt_id=51389c03-64da-4781-9fe8-7d221a7d1055)

Partial log (click to expand)
```
make[2]: Leaving directory '/private/tmp/nix-build-par2cmdline-0.8.0.drv-0/source'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/hqzc783f075m8h9l3iqz59yl9qblq0il-par2cmdline-0.8.0/share/man/man1'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 man/par2.1 '/nix/store/hqzc783f075m8h9l3iqz59yl9qblq0il-par2cmdline-0.8.0/share/man/man1'
make[1]: Leaving directory '/private/tmp/nix-build-par2cmdline-0.8.0.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/hqzc783f075m8h9l3iqz59yl9qblq0il-par2cmdline-0.8.0/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hqzc783f075m8h9l3iqz59yl9qblq0il-par2cmdline-0.8.0/bin
patching script interpreter paths in /nix/store/hqzc783f075m8h9l3iqz59yl9qblq0il-par2cmdline-0.8.0
/nix/store/hqzc783f075m8h9l3iqz59yl9qblq0il-par2cmdline-0.8.0
```
