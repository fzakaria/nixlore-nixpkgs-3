From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: fix darwin build
Date: Sun, 04 Nov 2018 12:41:41 +0000
Message-ID: <49708.c435666410@nixpkgs.nixlore.dev>
In-Reply-To: <49708@nixpkgs.nixlore.dev>
References: <49708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49708#issuecomment-435666410
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49708&attempt_id=bf1d2def-7cc8-4c6a-bd38-f45ecae36830)

Attempted: nix-index

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w4xb72ivawsvas139dr7h8h04qnwm0sz-nix-index-0.1.2
shrinking /nix/store/w4xb72ivawsvas139dr7h8h04qnwm0sz-nix-index-0.1.2/bin/nix-locate
shrinking /nix/store/w4xb72ivawsvas139dr7h8h04qnwm0sz-nix-index-0.1.2/bin/nix-index
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w4xb72ivawsvas139dr7h8h04qnwm0sz-nix-index-0.1.2/bin
patching script interpreter paths in /nix/store/w4xb72ivawsvas139dr7h8h04qnwm0sz-nix-index-0.1.2
/nix/store/w4xb72ivawsvas139dr7h8h04qnwm0sz-nix-index-0.1.2/etc/profile.d/command-not-found.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/w4xb72ivawsvas139dr7h8h04qnwm0sz-nix-index-0.1.2...
/nix/store/w4xb72ivawsvas139dr7h8h04qnwm0sz-nix-index-0.1.2
```
