From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python interpreter updates
Date: Thu, 02 Aug 2018 14:37:00 +0000
Message-ID: <44357.c409949245@nixpkgs.nixlore.dev>
In-Reply-To: <44357@nixpkgs.nixlore.dev>
References: <44357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44357#issuecomment-409949245
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44357&attempt_id=b8d6c5e6-ef75-41aa-a657-e9cd6b556d62)

Attempted: python34, python35

Partial log (click to expand)
```
gzipping man pages under /nix/store/4209p3farzkh4gv5lbp7yvr29sxl6ih4-python3-3.4.9/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4209p3farzkh4gv5lbp7yvr29sxl6ih4-python3-3.4.9/lib  /nix/store/4209p3farzkh4gv5lbp7yvr29sxl6ih4-python3-3.4.9/bin
patching script interpreter paths in /nix/store/4209p3farzkh4gv5lbp7yvr29sxl6ih4-python3-3.4.9
/nix/store/4209p3farzkh4gv5lbp7yvr29sxl6ih4-python3-3.4.9/lib/python3.4/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
/nix/store/4209p3farzkh4gv5lbp7yvr29sxl6ih4-python3-3.4.9/lib/python3.4/plat-darwin/regen: interpreter directive changed from " /bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
/nix/store/4209p3farzkh4gv5lbp7yvr29sxl6ih4-python3-3.4.9/lib/python3.4/config-3.4m/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
/nix/store/4209p3farzkh4gv5lbp7yvr29sxl6ih4-python3-3.4.9/lib/python3.4/config-3.4m/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
/nix/store/4209p3farzkh4gv5lbp7yvr29sxl6ih4-python3-3.4.9
/nix/store/l9s27dw50ngmifxw96i1h0y188b9ksqa-python3-3.5.6
```
