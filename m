From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Miniupnpd and bittorrent improvements
Date: Sun, 23 Sep 2018 03:14:09 +0000
Message-ID: <46443.c423788644@nixpkgs.nixlore.dev>
In-Reply-To: <46443@nixpkgs.nixlore.dev>
References: <46443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46443#issuecomment-423788644
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46443&attempt_id=1834d034-c179-47e5-b876-0aab24d5a557)

Attempted: tests.upnp, tests.bittorrent

Partial log (click to expand)
```
killing client2 (pid 598)
killing router (pid 610)
killing tracker (pid 622)
killing client1 (pid 634)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde2.ctl': Directory not empty
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/4x0dnz9r0a5mpadga0q0zkaa0811n70l-vm-test-run-upnp
/nix/store/l7bil5j2f8vkcp9jq8zldcpjprim9yy9-vm-test-run-bittorrent
```
