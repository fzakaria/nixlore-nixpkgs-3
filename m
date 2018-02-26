From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devilspie2: 0.42 -> 0.43
Date: Mon, 26 Feb 2018 05:57:17 +0000
Message-ID: <35626.c368398203@nixpkgs.nixlore.dev>
In-Reply-To: <35626@nixpkgs.nixlore.dev>
References: <35626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35626#issuecomment-368398203
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35626&attempt_id=d4ea3a78-d6d1-454d-9555-83394fbd282c)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z4swndlyky467lyhkl5gp2pj3qd8rp3i-devilspie2-0.43
shrinking /nix/store/z4swndlyky467lyhkl5gp2pj3qd8rp3i-devilspie2-0.43/bin/devilspie2
gzipping man pages under /nix/store/z4swndlyky467lyhkl5gp2pj3qd8rp3i-devilspie2-0.43/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z4swndlyky467lyhkl5gp2pj3qd8rp3i-devilspie2-0.43/bin
patching script interpreter paths in /nix/store/z4swndlyky467lyhkl5gp2pj3qd8rp3i-devilspie2-0.43
checking for references to /build in /nix/store/z4swndlyky467lyhkl5gp2pj3qd8rp3i-devilspie2-0.43...
/nix/store/z4swndlyky467lyhkl5gp2pj3qd8rp3i-devilspie2-0.43
```
