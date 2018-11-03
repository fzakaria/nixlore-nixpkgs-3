From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rspamd: Add support for included files
Date: Sat, 03 Nov 2018 15:51:05 +0000
Message-ID: <49620.c435598043@nixpkgs.nixlore.dev>
In-Reply-To: <49620@nixpkgs.nixlore.dev>
References: <49620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49620#issuecomment-435598043
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49620&attempt_id=2f4ff110-eb8b-4366-a7fe-4c0cc7c09563)

Attempted: tests.rspamd.customLuaRules

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 60.03s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/76nmwa6sjd5n1yij4gg3abdh19r02w1a-vm-test-run-rspamd-custom-lua-rules
```
