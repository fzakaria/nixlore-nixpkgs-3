From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [backport] Miniupnpd and bittorrent improvements (#46443)
Date: Sat, 06 Oct 2018 16:21:49 +0000
Message-ID: <47956.c427586706@nixpkgs.nixlore.dev>
In-Reply-To: <47956@nixpkgs.nixlore.dev>
References: <47956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47956#issuecomment-427586706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47956&attempt_id=608129b0-7b10-46a9-a0ad-66255201f0c5)

Attempted: tests.upnp, tests.bittorrent

Partial log (click to expand)
```
killing client2 (pid 598)
killing tracker (pid 610)
killing router (pid 621)
killing client1 (pid 633)
vde_switch: vde_switch: EOF on stdin, cleaning up and exiting
EOF on stdin, cleaning up and exiting
vde_switch: vde_switch: Could not remove ctl dir '/build/vde2.ctl': Directory not empty
Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/31f426shpb30iwgc7jk4gpp2zhhrnp0h-vm-test-run-upnp
/nix/store/c9fsq9jb2ms3grkdy642qn1zm9qdf4ww-vm-test-run-bittorrent
```
