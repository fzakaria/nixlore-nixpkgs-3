From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: 0.20.20 -> 0.20.21
Date: Mon, 20 Aug 2018 12:42:05 +0000
Message-ID: <45377.c414303182@nixpkgs.nixlore.dev>
In-Reply-To: <45377@nixpkgs.nixlore.dev>
References: <45377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45377#issuecomment-414303182
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45377&attempt_id=838129fa-c4de-49e4-8e4a-63748da253a9)

Attempted: tests.mpd

Partial log (click to expand)
```
error: the VM quit before connecting
the VM quit before connecting
cleaning up
killing client (pid 748)
killing serverALSA (pid 597)
killing serverPulseAudio (pid 672)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/v1cs6v9chqxb21y9wlj1nb17r7lqb5g6-vm-test-run-mpd.drv' failed with exit code 255
error: build of '/nix/store/v1cs6v9chqxb21y9wlj1nb17r7lqb5g6-vm-test-run-mpd.drv' failed
```
