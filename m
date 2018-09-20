From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pspg: 1.4.2 -> 1.6.2
Date: Thu, 20 Sep 2018 13:28:14 +0000
Message-ID: <46973.c423182909@nixpkgs.nixlore.dev>
In-Reply-To: <46973@nixpkgs.nixlore.dev>
References: <46973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46973#issuecomment-423182909
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46973&attempt_id=b84bae7e-72e0-41d6-870e-212f9ecd058f)

Attempted: pspg

Partial log (click to expand)
```
install flags: SHELL=/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash PREFIX=/nix/store/4bpn24bawg9m6flknfpggcj8igl94bwz-pspg-1.6.2 PKG_CONFIG=/nix/store/dj3sdmwgfqbnn09bdf6spzw5p58ck0jq-pkg-config-0.29.2/bin/pkg-config install
tools/install.sh bin pspg "/nix/store/4bpn24bawg9m6flknfpggcj8igl94bwz-pspg-1.6.2/bin"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4bpn24bawg9m6flknfpggcj8igl94bwz-pspg-1.6.2
shrinking /nix/store/4bpn24bawg9m6flknfpggcj8igl94bwz-pspg-1.6.2/bin/pspg
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4bpn24bawg9m6flknfpggcj8igl94bwz-pspg-1.6.2/bin
patching script interpreter paths in /nix/store/4bpn24bawg9m6flknfpggcj8igl94bwz-pspg-1.6.2
checking for references to /build in /nix/store/4bpn24bawg9m6flknfpggcj8igl94bwz-pspg-1.6.2...
/nix/store/4bpn24bawg9m6flknfpggcj8igl94bwz-pspg-1.6.2
```
