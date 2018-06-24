From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gromacs: 2018.1 -> 2018.2
Date: Sun, 24 Jun 2018 08:06:55 +0000
Message-ID: <42504.c399738031@nixpkgs.nixlore.dev>
In-Reply-To: <42504@nixpkgs.nixlore.dev>
References: <42504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42504#issuecomment-399738031
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42504&attempt_id=1a02089d-070f-479e-910b-ef835746123c)

Attempted: gromacs

Partial log (click to expand)
```
-- Installing: /nix/store/illh3rp28ipz35z0wipsfc18z4m03sah-gromacs-2018.2/bin/gmx-completion-gmx.bash
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/illh3rp28ipz35z0wipsfc18z4m03sah-gromacs-2018.2
shrinking /nix/store/illh3rp28ipz35z0wipsfc18z4m03sah-gromacs-2018.2/bin/gmx
shrinking /nix/store/illh3rp28ipz35z0wipsfc18z4m03sah-gromacs-2018.2/lib/libgromacs.so.3.2.0
gzipping man pages under /nix/store/illh3rp28ipz35z0wipsfc18z4m03sah-gromacs-2018.2/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/illh3rp28ipz35z0wipsfc18z4m03sah-gromacs-2018.2/lib  /nix/store/illh3rp28ipz35z0wipsfc18z4m03sah-gromacs-2018.2/bin
patching script interpreter paths in /nix/store/illh3rp28ipz35z0wipsfc18z4m03sah-gromacs-2018.2
checking for references to /build in /nix/store/illh3rp28ipz35z0wipsfc18z4m03sah-gromacs-2018.2...
```
