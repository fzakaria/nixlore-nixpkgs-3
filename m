From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdupes: 1.10.4 -> 1.11
Date: Sun, 04 Nov 2018 04:59:36 +0000
Message-ID: <49727.c435642435@nixpkgs.nixlore.dev>
In-Reply-To: <49727@nixpkgs.nixlore.dev>
References: <49727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49727#issuecomment-435642435
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49727&attempt_id=c1e55dcc-0e30-4638-a987-faa9d2d5a7e7)

Attempted: jdupes

Partial log (click to expand)
```
test -e /nix/store/ikv522h2gm3sxlhiyi56zrwckk892avs-jdupes-1.11/bin || mkdir -p /nix/store/ikv522h2gm3sxlhiyi56zrwckk892avs-jdupes-1.11/bin
test -e /nix/store/ikv522h2gm3sxlhiyi56zrwckk892avs-jdupes-1.11/share/man/man1 || mkdir -p /nix/store/ikv522h2gm3sxlhiyi56zrwckk892avs-jdupes-1.11/share/man/man1
install  -m 0755        jdupes   /nix/store/ikv522h2gm3sxlhiyi56zrwckk892avs-jdupes-1.11/bin/jdupes
install  -m 0644                jdupes.1 /nix/store/ikv522h2gm3sxlhiyi56zrwckk892avs-jdupes-1.11/share/man/man1/jdupes.1
post-installation fixup
gzipping man pages under /nix/store/ikv522h2gm3sxlhiyi56zrwckk892avs-jdupes-1.11/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ikv522h2gm3sxlhiyi56zrwckk892avs-jdupes-1.11/bin
patching script interpreter paths in /nix/store/ikv522h2gm3sxlhiyi56zrwckk892avs-jdupes-1.11
/nix/store/ikv522h2gm3sxlhiyi56zrwckk892avs-jdupes-1.11
```
