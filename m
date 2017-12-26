From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: Avoid patchShebangs in the darwin build
Date: Tue, 26 Dec 2017 20:45:10 +0000
Message-ID: <33084.r85589160@nixpkgs.nixlore.dev>
In-Reply-To: <33084@nixpkgs.nixlore.dev>
References: <33084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33084#pullrequestreview-85589160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-darwin

```
Removing /nix/store/l9pyyrga3zwkka9ik02c88fb6pnw67lj-libvirt-3.10.0/share/gtk-doc
rmdir: failed to remove '/nix/store/l9pyyrga3zwkka9ik02c88fb6pnw67lj-libvirt-3.10.0/share': Directory not empty
gzipping man pages under /nix/store/l9pyyrga3zwkka9ik02c88fb6pnw67lj-libvirt-3.10.0/share/man/
stripping (with flags -S) in /nix/store/l9pyyrga3zwkka9ik02c88fb6pnw67lj-libvirt-3.10.0/lib  /nix/store/l9pyyrga3zwkka9ik02c88fb6pnw67lj-libvirt-3.10.0/libexec  /nix/store/l9pyyrga3zwkka9ik02c88fb6pnw67lj-libvirt-3.10.0/bin  /nix/store/l9pyyrga3zwkka9ik02c88fb6pnw67lj-libvirt-3.10.0/sbin
patching script interpreter paths in /nix/store/l9pyyrga3zwkka9ik02c88fb6pnw67lj-libvirt-3.10.0
/nix/store/l9pyyrga3zwkka9ik02c88fb6pnw67lj-libvirt-3.10.0/bin/virt-pki-validate: interpreter directive changed from "/bin/sh" to "/nix/store/hiv85an0qyzj6ps88f5pvkbbdj8238nj-bash-4.4-p12/bin/sh"
/nix/store/l9pyyrga3zwkka9ik02c88fb6pnw67lj-libvirt-3.10.0/bin/virt-xml-validate: interpreter directive changed from "/bin/sh" to "/nix/store/hiv85an0qyzj6ps88f5pvkbbdj8238nj-bash-4.4-p12/bin/sh"
/nix/store/l9pyyrga3zwkka9ik02c88fb6pnw67lj-libvirt-3.10.0/libexec/libvirt-guests.sh: interpreter directive changed from "/bin/sh" to "/nix/store/hiv85an0qyzj6ps88f5pvkbbdj8238nj-bash-4.4-p12/bin/sh"
moving /nix/store/l9pyyrga3zwkka9ik02c88fb6pnw67lj-libvirt-3.10.0/sbin/* to /nix/store/l9pyyrga3zwkka9ik02c88fb6pnw67lj-libvirt-3.10.0/bin
/nix/store/l9pyyrga3zwkka9ik02c88fb6pnw67lj-libvirt-3.10.0
```
