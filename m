From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mupdf: bump to 1.12.0, apply CVE patch, add darwin support
Date: Fri, 23 Feb 2018 19:19:16 +0000
Message-ID: <35417.c368111850@nixpkgs.nixlore.dev>
In-Reply-To: <35417@nixpkgs.nixlore.dev>
References: <35417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35417#issuecomment-368111850
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35417&attempt_id=7236a6be-6e13-476b-b56e-41ca5da96262)

Partial log (click to expand)
```
stripping (with flags -S) in /nix/store/ls96h58754d60r7w8c8436zw1pdkh3c1-mupdf-1.12.0-bin/bin
patching script interpreter paths in /nix/store/ls96h58754d60r7w8c8436zw1pdkh3c1-mupdf-1.12.0-bin
stripping (with flags -S) in /nix/store/22gk8fj34i5g6svp2hxgd3ib1hvbz79y-mupdf-1.12.0-dev/lib
patching script interpreter paths in /nix/store/22gk8fj34i5g6svp2hxgd3ib1hvbz79y-mupdf-1.12.0-dev
stripping (with flags -S) in /nix/store/6pzl98spfmplm0m7yqiwy2kds4xjpcn3-mupdf-1.12.0/lib
patching script interpreter paths in /nix/store/6pzl98spfmplm0m7yqiwy2kds4xjpcn3-mupdf-1.12.0
gzipping man pages under /nix/store/k625n0zd3d5x62jipqsb7mni44fz3x0y-mupdf-1.12.0-man/share/man/
patching script interpreter paths in /nix/store/k625n0zd3d5x62jipqsb7mni44fz3x0y-mupdf-1.12.0-man
patching script interpreter paths in /nix/store/87kkgawghjg1m5gfgl8ra3q7vzcsm6ml-mupdf-1.12.0-doc
/nix/store/ls96h58754d60r7w8c8436zw1pdkh3c1-mupdf-1.12.0-bin
```
