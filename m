From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: 0.20.20 -> 0.20.21
Date: Mon, 20 Aug 2018 12:42:29 +0000
Message-ID: <45377.c414303285@nixpkgs.nixlore.dev>
In-Reply-To: <45377@nixpkgs.nixlore.dev>
References: <45377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45377#issuecomment-414303285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45377&attempt_id=db295404-ebc8-4ad0-a324-d7098ac17f1e)

Attempted: tests.mpd

Partial log (click to expand)
```
serverALSA: running command: sync
serverALSA: exit status 0
test script finished in 100.81s
cleaning up
killing serverPulseAudio (pid 652)
killing client (pid 670)
killing serverALSA (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/vg3fsp9gd8w3psbqgjd6wqk4n1kjp0bq-vm-test-run-mpd
```
