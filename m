From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prosody: add dataDir option
Date: Tue, 10 Apr 2018 08:19:38 +0000
Message-ID: <38643.c380015479@nixpkgs.nixlore.dev>
In-Reply-To: <38643@nixpkgs.nixlore.dev>
References: <38643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38643#issuecomment-380015479
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38643&attempt_id=14080d03-8ef3-40ec-aac1-fb093fd5ae2c)

Attempted: tests.prosody

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 96.08s
cleaning up
killing machine (pid 627)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/iql5gqh1ving1sb3pj15ln2n8kxvs0kf-vm-test-run-prosody
```
