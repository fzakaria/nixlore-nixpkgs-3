From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newlib: 3.0.0 -> 3.0.0.20180802
Date: Fri, 09 Nov 2018 15:20:29 +0000
Message-ID: <50029.c437391538@nixpkgs.nixlore.dev>
In-Reply-To: <50029@nixpkgs.nixlore.dev>
References: <50029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50029#issuecomment-437391538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50029&attempt_id=6133177b-b851-4058-8140-3f019a404c89)

Attempted: newlib

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install'.
make[2]: Leaving directory '/build/newlib-3.0.0.20180802/etc'
make[1]: Nothing to be done for 'install-target'.
make[1]: Leaving directory '/build/newlib-3.0.0.20180802'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z2pq6ynln0dbc910cggvwi4wc53bgg5h-newlib-3.0.0.20180802
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/z2pq6ynln0dbc910cggvwi4wc53bgg5h-newlib-3.0.0.20180802
checking for references to /build in /nix/store/z2pq6ynln0dbc910cggvwi4wc53bgg5h-newlib-3.0.0.20180802...
/nix/store/z2pq6ynln0dbc910cggvwi4wc53bgg5h-newlib-3.0.0.20180802
```
