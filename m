From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.internetarchive: 1.7.2 -> 1.8.1
Date: Sun, 18 Nov 2018 01:33:55 +0000
Message-ID: <50538.c439660539@nixpkgs.nixlore.dev>
In-Reply-To: <50538@nixpkgs.nixlore.dev>
References: <50538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50538#issuecomment-439660539
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50538&attempt_id=0fec5960-e263-41d9-8742-9c7b740c51b9)

Attempted: python27Packages.internetarchive, python36Packages.internetarchive

Partial log (click to expand)
```
Successfully installed internetarchive-1.8.0
/private/tmp/nix-build-python2.7-internetarchive-1.8.1.drv-0/source
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/87q4y2fhf3nl3vx18vrm5hqmlx34c8kn-python2.7-internetarchive-1.8.1/lib  /nix/store/87q4y2fhf3nl3vx18vrm5hqmlx34c8kn-python2.7-internetarchive-1.8.1/bin
patching script interpreter paths in /nix/store/87q4y2fhf3nl3vx18vrm5hqmlx34c8kn-python2.7-internetarchive-1.8.1
wrapping `/nix/store/8082vfiqfciccv5k2hhh2k4srrw4dlck-python3.6-internetarchive-1.8.1/bin/ia'...
wrapping `/nix/store/87q4y2fhf3nl3vx18vrm5hqmlx34c8kn-python2.7-internetarchive-1.8.1/bin/ia'...
/nix/store/87q4y2fhf3nl3vx18vrm5hqmlx34c8kn-python2.7-internetarchive-1.8.1
/nix/store/8082vfiqfciccv5k2hhh2k4srrw4dlck-python3.6-internetarchive-1.8.1
```
