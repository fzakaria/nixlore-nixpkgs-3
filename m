From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] os-prober: fix dependencies for version >= 1.75
Date: Thu, 31 May 2018 19:57:58 +0000
Message-ID: <41133.c393660655@nixpkgs.nixlore.dev>
In-Reply-To: <41133@nixpkgs.nixlore.dev>
References: <41133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41133#issuecomment-393660655
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41133&attempt_id=bad51589-a4cb-4516-95c4-57a364a4bbda)

Attempted: os-prober

Partial log (click to expand)
```
/nix/store/mk39m7psdgd0vq3v39r7kxarp93bvq9f-os-prober-1.76/lib/os-probes/mounted/efi/10elilo: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/mk39m7psdgd0vq3v39r7kxarp93bvq9f-os-prober-1.76/lib/os-probes/mounted/efi/20microsoft: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/mk39m7psdgd0vq3v39r7kxarp93bvq9f-os-prober-1.76/lib/os-probes/mounted/20macosx: interpreter directive changed from "/bin/sh -e" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh -e"
/nix/store/mk39m7psdgd0vq3v39r7kxarp93bvq9f-os-prober-1.76/lib/os-probes/init/10filesystems: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/mk39m7psdgd0vq3v39r7kxarp93bvq9f-os-prober-1.76/lib/linux-boot-probes/50mounted-tests: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/mk39m7psdgd0vq3v39r7kxarp93bvq9f-os-prober-1.76/lib/linux-boot-probes/mounted/40grub2: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/mk39m7psdgd0vq3v39r7kxarp93bvq9f-os-prober-1.76/lib/linux-boot-probes/mounted/90fallback: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/mk39m7psdgd0vq3v39r7kxarp93bvq9f-os-prober-1.76/lib/linux-boot-probes/mounted/40grub: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/mk39m7psdgd0vq3v39r7kxarp93bvq9f-os-prober-1.76/lib/linux-boot-probes/mounted/50lilo: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/mk39m7psdgd0vq3v39r7kxarp93bvq9f-os-prober-1.76...
```
