From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.merlin: 3.1.0 -> 3.2.1
Date: Mon, 08 Oct 2018 17:28:30 +0000
Message-ID: <48061.c427916497@nixpkgs.nixlore.dev>
In-Reply-To: <48061@nixpkgs.nixlore.dev>
References: <48061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48061#issuecomment-427916497
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48061&attempt_id=3fdf7315-4135-48c8-ae36-0d539445c3ce)

Attempted: ocamlPackages.merlin

Partial log (click to expand)
```
ln -s _build/install/default/bin/ocamlmerlin ./ocamlmerlin
ln -s _build/install/default/bin/ocamlmerlin-server ./ocamlmerlin-server
installing
Processing file merlin.install as merlin.
post-installation fixup
moving /nix/store/kp7p0vl189sfr1h4h10z6w02062agzkq-merlin-3.2.1/doc to /nix/store/kp7p0vl189sfr1h4h10z6w02062agzkq-merlin-3.2.1/share/doc
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kp7p0vl189sfr1h4h10z6w02062agzkq-merlin-3.2.1/lib  /nix/store/kp7p0vl189sfr1h4h10z6w02062agzkq-merlin-3.2.1/bin
patching script interpreter paths in /nix/store/kp7p0vl189sfr1h4h10z6w02062agzkq-merlin-3.2.1
/nix/store/kp7p0vl189sfr1h4h10z6w02062agzkq-merlin-3.2.1
```
