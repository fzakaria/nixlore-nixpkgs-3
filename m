From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] units: 2.17 -> 2.18
Date: Tue, 23 Oct 2018 13:39:44 +0000
Message-ID: <48863.c432250767@nixpkgs.nixlore.dev>
In-Reply-To: <48863@nixpkgs.nixlore.dev>
References: <48863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48863#issuecomment-432250767
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48863&attempt_id=59b95703-9820-4ead-bd4e-95af8d565f62)

Attempted: units

Partial log (click to expand)
```
  /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c units_cur_inst /nix/store/msx6pl2ypv1cvs2pd1x83mxhk7ayl7n4-units-2.18/bin/`echo units_cur|sed 's,x,x,'`;fi
if test no = yes; then make install-mks; fi
/nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/mkdir -p /nix/store/msx6pl2ypv1cvs2pd1x83mxhk7ayl7n4-units-2.18/bin
/nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c units /nix/store/msx6pl2ypv1cvs2pd1x83mxhk7ayl7n4-units-2.18/bin/`echo units|sed 's,x,x,'`
post-installation fixup
gzipping man pages under /nix/store/msx6pl2ypv1cvs2pd1x83mxhk7ayl7n4-units-2.18/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/msx6pl2ypv1cvs2pd1x83mxhk7ayl7n4-units-2.18/bin
patching script interpreter paths in /nix/store/msx6pl2ypv1cvs2pd1x83mxhk7ayl7n4-units-2.18
/nix/store/msx6pl2ypv1cvs2pd1x83mxhk7ayl7n4-units-2.18
```
