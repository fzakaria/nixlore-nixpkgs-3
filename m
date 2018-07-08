From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildSupport: add helpers for verifying code signatures
Date: Sun, 08 Jul 2018 21:54:44 +0000
Message-ID: <43233.c403320150@nixpkgs.nixlore.dev>
In-Reply-To: <43233@nixpkgs.nixlore.dev>
References: <43233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43233#issuecomment-403320150
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43233&attempt_id=35b78dbb-74b0-452d-8a48-016720456aa3)

Attempted: samba4

Partial log (click to expand)
```
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pbrwprlmjdr80hw69vi94liag3jrbxkf-samba-4.7.6-dev/lib 
patching script interpreter paths in /nix/store/pbrwprlmjdr80hw69vi94liag3jrbxkf-samba-4.7.6-dev
checking for references to /tmp/nix-build-samba-4.7.6.drv-0 in /nix/store/pbrwprlmjdr80hw69vi94liag3jrbxkf-samba-4.7.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/2600n568lxja2xkcd8dlcr5ifw2d1rq9-samba-4.7.6-man
gzipping man pages under /nix/store/2600n568lxja2xkcd8dlcr5ifw2d1rq9-samba-4.7.6-man/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2600n568lxja2xkcd8dlcr5ifw2d1rq9-samba-4.7.6-man
checking for references to /tmp/nix-build-samba-4.7.6.drv-0 in /nix/store/2600n568lxja2xkcd8dlcr5ifw2d1rq9-samba-4.7.6-man...
/nix/store/ls86kj3655g2cy8zspprbxvmlcvjnxkq-samba-4.7.6
```
