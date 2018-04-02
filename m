From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add user channels to the default nix path
Date: Mon, 02 Apr 2018 19:53:56 +0000
Message-ID: <38351.c378025334@nixpkgs.nixlore.dev>
In-Reply-To: <38351@nixpkgs.nixlore.dev>
References: <38351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38351#issuecomment-378025334
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38351&attempt_id=1f138961-1622-4ea8-9c40-6bf9dcf7119d)

Attempted: tests.env

Partial log (click to expand)
```
machine# [   16.950450] systemd[1]: Reached target Network.
machine# [   16.963572] systemd[1]: Starting DHCP Client...
machine# [   16.973408] systemd[1]: Starting Permit User Sessions...
machine: exit status 0
test script finished in 17.91s
cleaning up
killing machine (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/bclyfl8m4ib9wqsg29rzwkrhldff8lvb-vm-test-run-environment
```
