From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jansson: 2.10 -> 2.11
Date: Tue, 27 Feb 2018 03:28:37 +0000
Message-ID: <35725.c368735359@nixpkgs.nixlore.dev>
In-Reply-To: <35725@nixpkgs.nixlore.dev>
References: <35725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35725#issuecomment-368735359
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35725&attempt_id=2264318e-e09c-417f-bf34-00f46146b43e)

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/9ylym6dm8034043msfrqb19aklpr9qil-jansson-2.11/lib/pkgconfig'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 jansson.pc '/nix/store/9ylym6dm8034043msfrqb19aklpr9qil-jansson-2.11/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-jansson-2.11.drv-0/jansson-2.11'
make[1]: Leaving directory '/private/tmp/nix-build-jansson-2.11.drv-0/jansson-2.11'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9ylym6dm8034043msfrqb19aklpr9qil-jansson-2.11/lib
patching script interpreter paths in /nix/store/9ylym6dm8034043msfrqb19aklpr9qil-jansson-2.11
/nix/store/9ylym6dm8034043msfrqb19aklpr9qil-jansson-2.11
```
