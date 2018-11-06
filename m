From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth: 0.9.3 -> 0.9.4
Date: Tue, 06 Nov 2018 06:53:39 +0000
Message-ID: <49816.c436149480@nixpkgs.nixlore.dev>
In-Reply-To: <49816@nixpkgs.nixlore.dev>
References: <49816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49816#issuecomment-436149480
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49816&attempt_id=519d020c-a55b-45c3-aeca-18deaa43bb10)

Attempted: plymouth

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9xn7flqdjw5g2jpjhl0qqlvnr0g3mj0h-plymouth-0.9.4/lib  /nix/store/9xn7flqdjw5g2jpjhl0qqlvnr0g3mj0h-plymouth-0.9.4/bin  /nix/store/9xn7flqdjw5g2jpjhl0qqlvnr0g3mj0h-plymouth-0.9.4/sbin
patching script interpreter paths in /nix/store/9xn7flqdjw5g2jpjhl0qqlvnr0g3mj0h-plymouth-0.9.4
/nix/store/9xn7flqdjw5g2jpjhl0qqlvnr0g3mj0h-plymouth-0.9.4/sbin/plymouth-set-default-theme: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/9xn7flqdjw5g2jpjhl0qqlvnr0g3mj0h-plymouth-0.9.4/lib/plymouth/plymouth-populate-initrd: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/9xn7flqdjw5g2jpjhl0qqlvnr0g3mj0h-plymouth-0.9.4/lib/plymouth/plymouth-generate-initrd: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/9xn7flqdjw5g2jpjhl0qqlvnr0g3mj0h-plymouth-0.9.4/lib/plymouth/plymouth-update-initrd: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/9xn7flqdjw5g2jpjhl0qqlvnr0g3mj0h-plymouth-0.9.4...
moving /nix/store/9xn7flqdjw5g2jpjhl0qqlvnr0g3mj0h-plymouth-0.9.4/sbin/* to /nix/store/9xn7flqdjw5g2jpjhl0qqlvnr0g3mj0h-plymouth-0.9.4/bin
/nix/store/9xn7flqdjw5g2jpjhl0qqlvnr0g3mj0h-plymouth-0.9.4
```
