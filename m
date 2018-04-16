From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: python-digitalocean: fix build
Date: Mon, 16 Apr 2018 05:15:25 +0000
Message-ID: <38981.c381482053@nixpkgs.nixlore.dev>
In-Reply-To: <38981@nixpkgs.nixlore.dev>
References: <38981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38981#issuecomment-381482053
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38981&attempt_id=f35f7cea-1743-429d-9d17-b37b845a143e)

Attempted: python3.pkgs.digital-ocean

Partial log (click to expand)
```
Installing collected packages: python-digitalocean
Successfully installed python-digitalocean-1.13.2
/build/python-digitalocean-1.13.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rh2ys6w8jamqfgqfy7lzzf4wrshc8yac-python3.6-python-digitalocean-1.13.2
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rh2ys6w8jamqfgqfy7lzzf4wrshc8yac-python3.6-python-digitalocean-1.13.2/lib
patching script interpreter paths in /nix/store/rh2ys6w8jamqfgqfy7lzzf4wrshc8yac-python3.6-python-digitalocean-1.13.2
checking for references to /build in /nix/store/rh2ys6w8jamqfgqfy7lzzf4wrshc8yac-python3.6-python-digitalocean-1.13.2...
/nix/store/rh2ys6w8jamqfgqfy7lzzf4wrshc8yac-python3.6-python-digitalocean-1.13.2
```
