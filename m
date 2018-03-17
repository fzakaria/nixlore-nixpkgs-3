From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 3.10.0 -> 4.1.0
Date: Sat, 17 Mar 2018 05:08:28 +0000
Message-ID: <37214.c373895062@nixpkgs.nixlore.dev>
In-Reply-To: <37214@nixpkgs.nixlore.dev>
References: <37214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37214#issuecomment-373895062
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37214&attempt_id=c1ecc755-0bb0-437b-be52-fe0ef2e97ef6)

Attempted: libvirt

Partial log (click to expand)
```
Removing /nix/store/0qhiik3dbjl8xw98q46w7542z9ls50hw-libvirt-4.1.0/share/gtk-doc
rmdir: failed to remove '/nix/store/0qhiik3dbjl8xw98q46w7542z9ls50hw-libvirt-4.1.0/share': Directory not empty
gzipping man pages under /nix/store/0qhiik3dbjl8xw98q46w7542z9ls50hw-libvirt-4.1.0/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0qhiik3dbjl8xw98q46w7542z9ls50hw-libvirt-4.1.0/lib  /nix/store/0qhiik3dbjl8xw98q46w7542z9ls50hw-libvirt-4.1.0/libexec  /nix/store/0qhiik3dbjl8xw98q46w7542z9ls50hw-libvirt-4.1.0/bin  /nix/store/0qhiik3dbjl8xw98q46w7542z9ls50hw-libvirt-4.1.0/sbin
patching script interpreter paths in /nix/store/0qhiik3dbjl8xw98q46w7542z9ls50hw-libvirt-4.1.0
/nix/store/0qhiik3dbjl8xw98q46w7542z9ls50hw-libvirt-4.1.0/bin/virt-xml-validate: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/0qhiik3dbjl8xw98q46w7542z9ls50hw-libvirt-4.1.0/libexec/libvirt-guests.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
moving /nix/store/0qhiik3dbjl8xw98q46w7542z9ls50hw-libvirt-4.1.0/sbin/* to /nix/store/0qhiik3dbjl8xw98q46w7542z9ls50hw-libvirt-4.1.0/bin
/nix/store/0qhiik3dbjl8xw98q46w7542z9ls50hw-libvirt-4.1.0
```
