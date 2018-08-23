From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: ensure fsck Requires/After links are created in mount units
Date: Thu, 23 Aug 2018 11:41:09 +0000
Message-ID: <45451.c415385147@nixpkgs.nixlore.dev>
In-Reply-To: <45451@nixpkgs.nixlore.dev>
References: <45451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45451#issuecomment-415385147
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45451&attempt_id=64db199f-f823-4201-970c-da4341ebbc43)

Attempted: tests.fsck

Partial log (click to expand)
```
syncing
machine: running command: sync
machine: exit status 0
2 out of 2 tests succeeded
test script finished in 21.02s
cleaning up
killing machine (pid 609)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/1x3hifgg3cl0412sfkjz1ssd3przsh17-vm-test-run-fsck
```
