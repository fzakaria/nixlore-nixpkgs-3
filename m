From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [backport] Miniupnpd and bittorrent improvements (#46443)
Date: Sat, 06 Oct 2018 16:23:33 +0000
Message-ID: <47956.c427586848@nixpkgs.nixlore.dev>
In-Reply-To: <47956@nixpkgs.nixlore.dev>
References: <47956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47956#issuecomment-427586848
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47956&attempt_id=44640648-d27f-485b-8cc0-87c0db59fa4d)

Attempted: tests.upnp, tests.bittorrent

Partial log (click to expand)
```
cleaning up
killing router (pid 632)
killing client1 (pid 645)
killing client2 (pid 658)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: vde_switch: Could not remove ctl dir '/build/vde2.ctl': Directory not emptyCould not remove ctl dir '/build/vde1.ctl': Directory not empty

/nix/store/4hp58j2xcvzgj72r29ybc8clawj82jd3-vm-test-run-upnp
/nix/store/a0jmpks2x5ja2mv4bcxvyj7fx74iykai-vm-test-run-bittorrent
```
