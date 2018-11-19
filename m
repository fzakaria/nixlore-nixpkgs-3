From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: 3.1.3 -> 4.0.0
Date: Mon, 19 Nov 2018 05:52:16 +0000
Message-ID: <50675.c439779205@nixpkgs.nixlore.dev>
In-Reply-To: <50675@nixpkgs.nixlore.dev>
References: <50675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50675#issuecomment-439779205
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50675&attempt_id=4e3cb1af-aac2-48d6-9c9d-6a7dc32894d8)

Attempted: openmpi

Partial log (click to expand)
```
shrinking /nix/store/qg1vdpwrwk39j7xpnp4sr2fd2g4x7w80-openmpi-4.0.0/lib/libmpi_usempif08.so.40.20.0
shrinking /nix/store/qg1vdpwrwk39j7xpnp4sr2fd2g4x7w80-openmpi-4.0.0/lib/openmpi/libompi_dbg_msgq.so
gzipping man pages under /nix/store/qg1vdpwrwk39j7xpnp4sr2fd2g4x7w80-openmpi-4.0.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qg1vdpwrwk39j7xpnp4sr2fd2g4x7w80-openmpi-4.0.0/lib  /nix/store/qg1vdpwrwk39j7xpnp4sr2fd2g4x7w80-openmpi-4.0.0/bin
patching script interpreter paths in /nix/store/qg1vdpwrwk39j7xpnp4sr2fd2g4x7w80-openmpi-4.0.0
checking for references to /build in /nix/store/qg1vdpwrwk39j7xpnp4sr2fd2g4x7w80-openmpi-4.0.0...
cannot link '/nix/store/.links/17s8pmqxpb98r5jb9nl4nl492xzivma1k8i63hr5r6cry0cqz8bq' to '/nix/store/qg1vdpwrwk39j7xpnp4sr2fd2g4x7w80-openmpi-4.0.0/share/man/man3/MPI_Win_flush_local.3.gz': No space left on device
cannot link '/nix/store/.links/0k0b5jr516jlj1xrzn4vanb2z2jqbrvadcgzcsyl7gjg6paw4fpf' to '/nix/store/qg1vdpwrwk39j7xpnp4sr2fd2g4x7w80-openmpi-4.0.0/bin/orte-clean': No space left on device
/nix/store/qg1vdpwrwk39j7xpnp4sr2fd2g4x7w80-openmpi-4.0.0
```
