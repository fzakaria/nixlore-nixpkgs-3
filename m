From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Miniupnpd and bittorrent improvements
Date: Sun, 23 Sep 2018 03:20:46 +0000
Message-ID: <46443.c423788884@nixpkgs.nixlore.dev>
In-Reply-To: <46443@nixpkgs.nixlore.dev>
References: <46443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46443#issuecomment-423788884
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46443&attempt_id=182dfc76-119d-4ace-ad93-77173897559d)

Attempted: tests.upnp, tests.bittorrent

Partial log (click to expand)
```
killing client1 (pid 632)
killing client2 (pid 644)
killing router (pid 657)
killing tracker (pid 671)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not emptyCould not remove ctl dir '/build/vde2.ctl': Directory not empty

/nix/store/w69zsfyxms8caag9qfpkx2yzd3g5aihp-vm-test-run-upnp
/nix/store/7cyikibrncln0nyni9s0p3xwicsf7y2v-vm-test-run-bittorrent
```
