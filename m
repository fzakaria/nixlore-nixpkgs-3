From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: 4.17.0 -> 4.18.0
Date: Sun, 19 Aug 2018 07:08:39 +0000
Message-ID: <45218.c414108511@nixpkgs.nixlore.dev>
In-Reply-To: <45218@nixpkgs.nixlore.dev>
References: <45218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45218#issuecomment-414108511
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45218&attempt_id=4034c376-2c53-4f7e-a1c3-b20e1e72ca58)

Attempted: tests.firewall

Partial log (click to expand)
```
walled# [  282.311526] systemd[1]: Startup finished in 1min 39.669s (kernel) + 3min 2.572s (userspace) = 4min 42.242s.
error: timed out waiting for the VM to connect
timed out waiting for the VM to connect
cleaning up
killing attacker (pid 612)
killing walled (pid 600)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/zm0qxx6qlad61x0ammv5h0lr0b8glnbb-vm-test-run-firewall.drv' failed with exit code 4
error: build of '/nix/store/zm0qxx6qlad61x0ammv5h0lr0b8glnbb-vm-test-run-firewall.drv' failed
```
