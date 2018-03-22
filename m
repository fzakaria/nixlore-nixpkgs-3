From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamripper: Enable darwin build
Date: Thu, 22 Mar 2018 20:55:36 +0000
Message-ID: <37644.c375454522@nixpkgs.nixlore.dev>
In-Reply-To: <37644@nixpkgs.nixlore.dev>
References: <37644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37644#issuecomment-375454522
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37644&attempt_id=33d6eeb6-041f-4fe2-a5bb-0ae6208232fd)

Attempted: streamripper

Partial log (click to expand)
```
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 './streamripper.1' '/nix/store/cbxmg72pmpsp38nb5ll04sa4qw8vjyrm-streamripper-1.64.6/share/man/man1/streamripper.1'
make[2]: Leaving directory '/private/tmp/nix-build-streamripper-1.64.6.drv-0/streamripper-1.64.6'
make[1]: Leaving directory '/private/tmp/nix-build-streamripper-1.64.6.drv-0/streamripper-1.64.6'
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/cbxmg72pmpsp38nb5ll04sa4qw8vjyrm-streamripper-1.64.6/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/cbxmg72pmpsp38nb5ll04sa4qw8vjyrm-streamripper-1.64.6/bin
patching script interpreter paths in /nix/store/cbxmg72pmpsp38nb5ll04sa4qw8vjyrm-streamripper-1.64.6
/nix/store/cbxmg72pmpsp38nb5ll04sa4qw8vjyrm-streamripper-1.64.6
```
