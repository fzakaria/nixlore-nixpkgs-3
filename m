From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/prosody: use sqlite database
Date: Sat, 22 Sep 2018 20:31:01 +0000
Message-ID: <47185.c423771211@nixpkgs.nixlore.dev>
In-Reply-To: <47185@nixpkgs.nixlore.dev>
References: <47185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47185#issuecomment-423771211
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47185&attempt_id=207a7ad5-2f01-41b5-88fd-d482480e4bf3)

Attempted: tests.prosody

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 94.61s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/miykm4x351wxa45zwpzzq8draiq8qwlw-vm-test-run-prosody
```
