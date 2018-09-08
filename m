From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Rygel
Date: Sat, 08 Sep 2018 05:34:51 +0000
Message-ID: <45045.c419614867@nixpkgs.nixlore.dev>
In-Reply-To: <45045@nixpkgs.nixlore.dev>
References: <45045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45045#issuecomment-419614867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45045&attempt_id=463a0bea-8e1e-4868-a9f7-db690f817b44)

Attempted: gnome3.rygel, gssdp, gupnp, gupnp-av, gupnp-dlna, gupnp-igd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/jcz3yraq22d77x7j736blnhq7bwxck47-rygel-0.36.2-devdoc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/jcz3yraq22d77x7j736blnhq7bwxck47-rygel-0.36.2-devdoc
checking for references to /build in /nix/store/jcz3yraq22d77x7j736blnhq7bwxck47-rygel-0.36.2-devdoc...
/nix/store/f5ivnwbn18rr2l2i3hlzg3dxcbd8h3gv-rygel-0.36.2
/nix/store/gr9y3v9ycwahjxxwnyliakf62xv69zyj-gssdp-1.0.2
/nix/store/9p18p9jc3slivlrpx7hz54kdb81ywzk7-gupnp-1.0.3
/nix/store/qk5lqnhn5aaq9lalxglav5x1kbkx39z2-gupnp-av-0.12.10
/nix/store/1v1wjk5yyy85pb592cj9fpql9px4is0c-gupnp-dlna-0.10.5
/nix/store/mb51ican8agwr09zd4rw2nldzgv6zr8p-gupnp-igd-0.2.5
```
