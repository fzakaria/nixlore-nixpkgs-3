From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: include icc profile validation patch
Date: Fri, 05 Oct 2018 21:47:36 +0000
Message-ID: <47937.c427507905@nixpkgs.nixlore.dev>
In-Reply-To: <47937@nixpkgs.nixlore.dev>
References: <47937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47937#issuecomment-427507905
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47937&attempt_id=0b5b8b09-d55c-401c-a824-181557d01db0)

Attempted: ghostscript

Partial log (click to expand)
```
/nix/store/45vr9k6v8419v8qmz9ri5z0df5miv1vc-ghostscript-9.24/bin/ps2pdfwr: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/45vr9k6v8419v8qmz9ri5z0df5miv1vc-ghostscript-9.24/bin/ps2ps: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/45vr9k6v8419v8qmz9ri5z0df5miv1vc-ghostscript-9.24/bin/ps2ps2: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/45vr9k6v8419v8qmz9ri5z0df5miv1vc-ghostscript-9.24/bin/unix-lpr.sh: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
gzipping man pages under /nix/store/7ab8d7cradrv1d021sxbz1s2nkxz0kyl-ghostscript-9.24-man/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/7ab8d7cradrv1d021sxbz1s2nkxz0kyl-ghostscript-9.24-man
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/pqhxczdd0id3924n85bxwc0j32kh9zds-ghostscript-9.24-doc
/nix/store/45vr9k6v8419v8qmz9ri5z0df5miv1vc-ghostscript-9.24
```
