From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add user channels to the default nix path
Date: Mon, 02 Apr 2018 19:26:52 +0000
Message-ID: <38351.c378018349@nixpkgs.nixlore.dev>
In-Reply-To: <38351@nixpkgs.nixlore.dev>
References: <38351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38351#issuecomment-378018349
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38351&attempt_id=2aa28492-5c2c-4b6c-a4da-43bb1932316f)

Attempted: tests.login

Partial log (click to expand)
```
machine# [   24.283377] reboot: Restarting system
machine# [   24.283727] reboot: machine restart
vde_switch: EOF data port: Interrupted system call
collecting coverage data
syncing
6 out of 6 tests succeeded
test script finished in 26.36s
vde_switch: EOF on stdin, cleaning up and exiting
cleaning up
/nix/store/vnpn36ygig7xw3liw5b8xpamgn4jpij5-vm-test-run-login
```
