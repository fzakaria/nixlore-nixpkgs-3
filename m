From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] build GTK icon caches for some packages
Date: Mon, 12 Nov 2018 23:27:20 +0000
Message-ID: <47690.c438068075@nixpkgs.nixlore.dev>
In-Reply-To: <47690@nixpkgs.nixlore.dev>
References: <47690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47690#issuecomment-438068075
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47690&attempt_id=77d4255b-e79e-47a2-8838-c01fedba3b57)

Attempted: gnome-themes-extra, maia-icon-theme, paper-icon-theme

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/zapz4vb59csphhkcwlafzv9p08rdl0bx-gnome-themes-extra-3.28
shrinking /nix/store/zapz4vb59csphhkcwlafzv9p08rdl0bx-gnome-themes-extra-3.28/lib/gtk-2.0/2.10.0/engines/libadwaita.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zapz4vb59csphhkcwlafzv9p08rdl0bx-gnome-themes-extra-3.28/lib
patching script interpreter paths in /nix/store/zapz4vb59csphhkcwlafzv9p08rdl0bx-gnome-themes-extra-3.28
checking for references to /build in /nix/store/zapz4vb59csphhkcwlafzv9p08rdl0bx-gnome-themes-extra-3.28...
gtk-update-icon-cache: Cache file created successfully.
/nix/store/zapz4vb59csphhkcwlafzv9p08rdl0bx-gnome-themes-extra-3.28
/nix/store/pzd4x2lbrzrv6kz7ydbg334c2vafq7sx-maia-icon-theme-2018-02-24
/nix/store/bnqbxylrxhwyghslrfhlp6iwlzk4rk5i-paper-icon-theme-2018-06-24
```
