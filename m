From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baresip: 0.5.10 -> 0.5.11
Date: Tue, 16 Oct 2018 07:57:31 +0000
Message-ID: <48542.c430139053@nixpkgs.nixlore.dev>
In-Reply-To: <48542@nixpkgs.nixlore.dev>
References: <48542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48542#issuecomment-430139053
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48542&attempt_id=7d99fcbd-7e5c-4bbd-bcb0-cbf032e97063)

Attempted: baresip

Partial log (click to expand)
```
shrinking /nix/store/l6sfvbr2wrarjgdyqnn156g76yrcc7lx-baresip-0.5.11/lib/baresip/modules/ice.so
shrinking /nix/store/l6sfvbr2wrarjgdyqnn156g76yrcc7lx-baresip-0.5.11/lib/baresip/modules/turn.so
shrinking /nix/store/l6sfvbr2wrarjgdyqnn156g76yrcc7lx-baresip-0.5.11/lib/baresip/modules/stun.so
shrinking /nix/store/l6sfvbr2wrarjgdyqnn156g76yrcc7lx-baresip-0.5.11/lib/baresip/modules/dtmfio.so
shrinking /nix/store/l6sfvbr2wrarjgdyqnn156g76yrcc7lx-baresip-0.5.11/bin/baresip
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l6sfvbr2wrarjgdyqnn156g76yrcc7lx-baresip-0.5.11/lib  /nix/store/l6sfvbr2wrarjgdyqnn156g76yrcc7lx-baresip-0.5.11/bin
patching script interpreter paths in /nix/store/l6sfvbr2wrarjgdyqnn156g76yrcc7lx-baresip-0.5.11
checking for references to /build in /nix/store/l6sfvbr2wrarjgdyqnn156g76yrcc7lx-baresip-0.5.11...
/nix/store/l6sfvbr2wrarjgdyqnn156g76yrcc7lx-baresip-0.5.11
```
