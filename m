From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modules/virtualisation/qemu-vm: always enable serial console
Date: Sat, 05 May 2018 12:30:32 +0000
Message-ID: <40004.c386802254@nixpkgs.nixlore.dev>
In-Reply-To: <40004@nixpkgs.nixlore.dev>
References: <40004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40004#issuecomment-386802254
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40004&attempt_id=f2ef60c5-a084-488a-b78c-cb66d7dc25a2)

Attempted: tests.ipv6

Partial log (click to expand)
```
server: exit status 0
3 out of 3 tests succeeded
test script finished in 48.67s
cleaning up
killing router (pid 627)
killing client (pid 646)
killing server (pid 659)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/fjnlv11dk71zplp36j5mg455wlca6dz9-vm-test-run-ipv6
```
