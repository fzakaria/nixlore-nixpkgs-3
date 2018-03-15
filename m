From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 3.10.0 -> 4.1.0
Date: Thu, 15 Mar 2018 02:20:45 +0000
Message-ID: <37053.c373238586@nixpkgs.nixlore.dev>
In-Reply-To: <37053@nixpkgs.nixlore.dev>
References: <37053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37053#issuecomment-373238586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37053&attempt_id=147ea308-1b47-4710-94a1-1fa130bdb3bc)

Attempted: libvirt

Partial log (click to expand)
```
Removing /nix/store/a3lxj4rcnl936hvgsjnv50m8q8bsz8l3-libvirt-4.1.0/share/gtk-doc
rmdir: failed to remove '/nix/store/a3lxj4rcnl936hvgsjnv50m8q8bsz8l3-libvirt-4.1.0/share': Directory not empty
gzipping man pages under /nix/store/a3lxj4rcnl936hvgsjnv50m8q8bsz8l3-libvirt-4.1.0/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/a3lxj4rcnl936hvgsjnv50m8q8bsz8l3-libvirt-4.1.0/lib  /nix/store/a3lxj4rcnl936hvgsjnv50m8q8bsz8l3-libvirt-4.1.0/libexec  /nix/store/a3lxj4rcnl936hvgsjnv50m8q8bsz8l3-libvirt-4.1.0/bin  /nix/store/a3lxj4rcnl936hvgsjnv50m8q8bsz8l3-libvirt-4.1.0/sbin
patching script interpreter paths in /nix/store/a3lxj4rcnl936hvgsjnv50m8q8bsz8l3-libvirt-4.1.0
/nix/store/a3lxj4rcnl936hvgsjnv50m8q8bsz8l3-libvirt-4.1.0/bin/virt-xml-validate: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/a3lxj4rcnl936hvgsjnv50m8q8bsz8l3-libvirt-4.1.0/libexec/libvirt-guests.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
moving /nix/store/a3lxj4rcnl936hvgsjnv50m8q8bsz8l3-libvirt-4.1.0/sbin/* to /nix/store/a3lxj4rcnl936hvgsjnv50m8q8bsz8l3-libvirt-4.1.0/bin
/nix/store/a3lxj4rcnl936hvgsjnv50m8q8bsz8l3-libvirt-4.1.0
```
