From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awf: 1.3.1 -> 1.4.0
Date: Tue, 16 Oct 2018 08:01:49 +0000
Message-ID: <48543.c430140345@nixpkgs.nixlore.dev>
In-Reply-To: <48543@nixpkgs.nixlore.dev>
References: <48543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48543#issuecomment-430140345
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48543&attempt_id=6fe9e2d8-b160-4c4c-9489-c66672d3a87a)

Attempted: awf

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/d4d6wzki3p3zsvvvxjhzds8pvyijgffk-awf-1.4.0/bin/awf-gtk2
Wrapping program /nix/store/d4d6wzki3p3zsvvvxjhzds8pvyijgffk-awf-1.4.0/bin/awf-gtk3
shrinking RPATHs of ELF executables and libraries in /nix/store/d4d6wzki3p3zsvvvxjhzds8pvyijgffk-awf-1.4.0
shrinking /nix/store/d4d6wzki3p3zsvvvxjhzds8pvyijgffk-awf-1.4.0/bin/.awf-gtk3-wrapped
shrinking /nix/store/d4d6wzki3p3zsvvvxjhzds8pvyijgffk-awf-1.4.0/bin/.awf-gtk2-wrapped
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d4d6wzki3p3zsvvvxjhzds8pvyijgffk-awf-1.4.0/bin
patching script interpreter paths in /nix/store/d4d6wzki3p3zsvvvxjhzds8pvyijgffk-awf-1.4.0
checking for references to /build in /nix/store/d4d6wzki3p3zsvvvxjhzds8pvyijgffk-awf-1.4.0...
```
