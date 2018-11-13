From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: apply pruneLibtoolFiles
Date: Tue, 13 Nov 2018 05:58:19 +0000
Message-ID: <50296.c438147065@nixpkgs.nixlore.dev>
In-Reply-To: <50296@nixpkgs.nixlore.dev>
References: <50296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50296#issuecomment-438147065
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50296&attempt_id=7f16b1f8-be6a-4674-9f23-9067c1b82622)

Attempted: libvirt

Partial log (click to expand)
```
Removing /nix/store/nhl4721ajvax0yyhz7ysm2v19masqjmx-libvirt-4.7.0/share/gtk-doc
rmdir: failed to remove '/nix/store/nhl4721ajvax0yyhz7ysm2v19masqjmx-libvirt-4.7.0/share': Directory not empty
gzipping man pages under /nix/store/nhl4721ajvax0yyhz7ysm2v19masqjmx-libvirt-4.7.0/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nhl4721ajvax0yyhz7ysm2v19masqjmx-libvirt-4.7.0/lib  /nix/store/nhl4721ajvax0yyhz7ysm2v19masqjmx-libvirt-4.7.0/libexec  /nix/store/nhl4721ajvax0yyhz7ysm2v19masqjmx-libvirt-4.7.0/bin  /nix/store/nhl4721ajvax0yyhz7ysm2v19masqjmx-libvirt-4.7.0/sbin
patching script interpreter paths in /nix/store/nhl4721ajvax0yyhz7ysm2v19masqjmx-libvirt-4.7.0
/nix/store/nhl4721ajvax0yyhz7ysm2v19masqjmx-libvirt-4.7.0/bin/virt-xml-validate: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/nhl4721ajvax0yyhz7ysm2v19masqjmx-libvirt-4.7.0/libexec/libvirt-guests.sh: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
moving /nix/store/nhl4721ajvax0yyhz7ysm2v19masqjmx-libvirt-4.7.0/sbin/* to /nix/store/nhl4721ajvax0yyhz7ysm2v19masqjmx-libvirt-4.7.0/bin
/nix/store/nhl4721ajvax0yyhz7ysm2v19masqjmx-libvirt-4.7.0
```
