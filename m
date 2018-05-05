From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modules/virtualisation/qemu-vm: always enable serial console
Date: Sat, 05 May 2018 12:29:56 +0000
Message-ID: <40004.c386802202@nixpkgs.nixlore.dev>
In-Reply-To: <40004@nixpkgs.nixlore.dev>
References: <40004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40004#issuecomment-386802202
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40004&attempt_id=e96e4bc7-cc79-4695-8773-8f8e702640d8)

Attempted: tests.ipv6

Partial log (click to expand)
```
error: the VM quit before connecting
the VM quit before connecting
cleaning up
killing server (pid 660)
killing router (pid 593)
killing client (pid 672)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/g83pjmqqybvsxiiwcdzz1mnwl4vs5acx-vm-test-run-ipv6.drv' failed with exit code 255
error: build of '/nix/store/g83pjmqqybvsxiiwcdzz1mnwl4vs5acx-vm-test-run-ipv6.drv' failed
```
