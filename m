From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toxic: 0.8.2 -> 0.8.3
Date: Thu, 08 Nov 2018 18:08:36 +0000
Message-ID: <49925.c437099759@nixpkgs.nixlore.dev>
In-Reply-To: <49925@nixpkgs.nixlore.dev>
References: <49925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49925#issuecomment-437099759
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49925&attempt_id=9cbb7dab-6368-4ef2-b72e-c8e1b344d9a3)

Attempted: toxic

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1da2b9nv3c0671krffnjyibxs9lss2bz-toxic-0.8.3
shrinking /nix/store/1da2b9nv3c0671krffnjyibxs9lss2bz-toxic-0.8.3/bin/toxic
gzipping man pages under /nix/store/1da2b9nv3c0671krffnjyibxs9lss2bz-toxic-0.8.3/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1da2b9nv3c0671krffnjyibxs9lss2bz-toxic-0.8.3/bin
patching script interpreter paths in /nix/store/1da2b9nv3c0671krffnjyibxs9lss2bz-toxic-0.8.3
checking for references to /build in /nix/store/1da2b9nv3c0671krffnjyibxs9lss2bz-toxic-0.8.3...
/nix/store/1da2b9nv3c0671krffnjyibxs9lss2bz-toxic-0.8.3
```
