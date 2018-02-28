From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] praat: 5.4.17 -> 6.0.37
Date: Wed, 28 Feb 2018 03:50:07 +0000
Message-ID: <35975.c369112714@nixpkgs.nixlore.dev>
In-Reply-To: <35975@nixpkgs.nixlore.dev>
References: <35975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35975#issuecomment-369112714
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35975&attempt_id=43bca091-000b-4377-88d0-04bac628efe9)

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/igl5hb1k2wwkms75y5vfs5cvd7a32i34-praat-6.0.37
shrinking /nix/store/igl5hb1k2wwkms75y5vfs5cvd7a32i34-praat-6.0.37/bin/praat
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/igl5hb1k2wwkms75y5vfs5cvd7a32i34-praat-6.0.37/bin 
patching script interpreter paths in /nix/store/igl5hb1k2wwkms75y5vfs5cvd7a32i34-praat-6.0.37
checking for references to /tmp/nix-build-praat-6.0.37.drv-0 in /nix/store/igl5hb1k2wwkms75y5vfs5cvd7a32i34-praat-6.0.37...
/nix/store/igl5hb1k2wwkms75y5vfs5cvd7a32i34-praat-6.0.37
```
