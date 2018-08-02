From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python interpreter updates
Date: Thu, 02 Aug 2018 14:50:53 +0000
Message-ID: <44357.c409954102@nixpkgs.nixlore.dev>
In-Reply-To: <44357@nixpkgs.nixlore.dev>
References: <44357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44357#issuecomment-409954102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44357&attempt_id=a005f88d-3d39-49b9-a08b-130e53a67ea2)

Attempted: python34, python35

Partial log (click to expand)
```
gzipping man pages under /nix/store/l9s27dw50ngmifxw96i1h0y188b9ksqa-python3-3.5.6/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l9s27dw50ngmifxw96i1h0y188b9ksqa-python3-3.5.6/lib  /nix/store/l9s27dw50ngmifxw96i1h0y188b9ksqa-python3-3.5.6/bin
patching script interpreter paths in /nix/store/l9s27dw50ngmifxw96i1h0y188b9ksqa-python3-3.5.6
/nix/store/l9s27dw50ngmifxw96i1h0y188b9ksqa-python3-3.5.6/lib/python3.5/config-3.5m/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
/nix/store/l9s27dw50ngmifxw96i1h0y188b9ksqa-python3-3.5.6/lib/python3.5/config-3.5m/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
/nix/store/l9s27dw50ngmifxw96i1h0y188b9ksqa-python3-3.5.6/lib/python3.5/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
/nix/store/l9s27dw50ngmifxw96i1h0y188b9ksqa-python3-3.5.6/lib/python3.5/plat-darwin/regen: interpreter directive changed from " /bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
/nix/store/4209p3farzkh4gv5lbp7yvr29sxl6ih4-python3-3.4.9
/nix/store/l9s27dw50ngmifxw96i1h0y188b9ksqa-python3-3.5.6
```
