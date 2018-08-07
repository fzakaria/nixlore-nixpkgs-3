From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20180708 -> 0.0.20180802
Date: Tue, 07 Aug 2018 20:49:27 +0000
Message-ID: <44490.c411197641@nixpkgs.nixlore.dev>
In-Reply-To: <44490@nixpkgs.nixlore.dev>
References: <44490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44490#issuecomment-411197641
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44490&attempt_id=95f22c8c-d657-4874-8451-7af38a7f32bc)

Attempted: linuxPackages.wireguard

Partial log (click to expand)
```
  CC      block/bsg.o
  CC      block/bsg-lib.o
  CC      block/blk-cgroup.o
  CC      block/blk-throttle.o
  CC      block/noop-iosched.o
  CC      block/deadline-iosched.o
  CC      block/cfq-iosched.o
building of '/nix/store/jhancd0z4cqqx5sbcazfqf8a1rgv0gg3-linux-4.14.61.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/qi404nd3wgh57jkvzwmsm7bsby8yvkym-wireguard-0.0.20180802.drv': 1 dependencies couldn't be built
error: build of '/nix/store/qi404nd3wgh57jkvzwmsm7bsby8yvkym-wireguard-0.0.20180802.drv' failed
```
