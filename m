From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] motion: 4.1.1 -> 4.2
Date: Wed, 14 Nov 2018 17:52:55 +0000
Message-ID: <50339.c438755874@nixpkgs.nixlore.dev>
In-Reply-To: <50339@nixpkgs.nixlore.dev>
References: <50339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50339#issuecomment-438755874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50339&attempt_id=4e743580-34e5-457b-9e14-3f3e03963ae1)

Attempted: motion

Partial log (click to expand)
```
can be found in /nix/store/kpilqpi565xb1slkbx6s12q3xpjlkbsy-motion-4.2/share/motion/examples.

post-installation fixup
gzipping man pages under /nix/store/kpilqpi565xb1slkbx6s12q3xpjlkbsy-motion-4.2/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kpilqpi565xb1slkbx6s12q3xpjlkbsy-motion-4.2/bin
patching script interpreter paths in /nix/store/kpilqpi565xb1slkbx6s12q3xpjlkbsy-motion-4.2
/nix/store/kpilqpi565xb1slkbx6s12q3xpjlkbsy-motion-4.2/share/motion/examples/motion.init-Debian: interpreter directive changed from " /bin/bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/kpilqpi565xb1slkbx6s12q3xpjlkbsy-motion-4.2/share/motion/examples/motion.init-FreeBSD.sh: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/kpilqpi565xb1slkbx6s12q3xpjlkbsy-motion-4.2
```
