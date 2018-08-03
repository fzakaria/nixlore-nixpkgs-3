From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpd: add nfs and smb support
Date: Fri, 03 Aug 2018 19:40:50 +0000
Message-ID: <43934.c410356322@nixpkgs.nixlore.dev>
In-Reply-To: <43934@nixpkgs.nixlore.dev>
References: <43934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43934#issuecomment-410356322
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43934&attempt_id=4c2f7d59-9faa-4faf-ae91-c4016db41197)

Attempted: tests.mpd

Partial log (click to expand)
```
serverALSA: running command: sync
serverALSA: exit status 0
test script finished in 113.92s
cleaning up
killing serverPulseAudio (pid 654)
killing client (pid 679)
killing serverALSA (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/669qiymg6q5qs11i08q2lmr6v8n66q70-vm-test-run-mpd
```
