From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prosody: add dataDir option
Date: Tue, 10 Apr 2018 08:06:44 +0000
Message-ID: <38643.c380012095@nixpkgs.nixlore.dev>
In-Reply-To: <38643@nixpkgs.nixlore.dev>
References: <38643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38643#issuecomment-380012095
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38643&attempt_id=0af7b060-6a61-437b-9e49-8987bfee2e11)

Attempted: tests.prosody

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 80.04s
cleaning up
killing machine (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/3p2lxq9ng7a096slypqdray3fms7czj9-vm-test-run-prosody
```
