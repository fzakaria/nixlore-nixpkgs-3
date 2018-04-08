From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipgrab: 3.6.2 -> 3.6.8
Date: Sun, 08 Apr 2018 02:18:12 +0000
Message-ID: <38587.c379513745@nixpkgs.nixlore.dev>
In-Reply-To: <38587@nixpkgs.nixlore.dev>
References: <38587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38587#issuecomment-379513745
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38587&attempt_id=fb1b3853-4d27-4e65-9ae1-0c5052f165f0)

Attempted: clipgrab

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1y989g5la7p05gizhmkbiq8k7c93yv27-clipgrab-3.6.8
shrinking /nix/store/1y989g5la7p05gizhmkbiq8k7c93yv27-clipgrab-3.6.8/bin/clipgrab
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1y989g5la7p05gizhmkbiq8k7c93yv27-clipgrab-3.6.8/bin
patching script interpreter paths in /nix/store/1y989g5la7p05gizhmkbiq8k7c93yv27-clipgrab-3.6.8
checking for references to /tmp/nix-build-clipgrab-3.6.8.drv-0 in /nix/store/1y989g5la7p05gizhmkbiq8k7c93yv27-clipgrab-3.6.8...
/nix/store/1y989g5la7p05gizhmkbiq8k7c93yv27-clipgrab-3.6.8
```
