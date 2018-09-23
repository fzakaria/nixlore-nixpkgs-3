From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgtap: 0.98.0 -> 0.99.0
Date: Sun, 23 Sep 2018 12:34:21 +0000
Message-ID: <46980.c423813328@nixpkgs.nixlore.dev>
In-Reply-To: <46980@nixpkgs.nixlore.dev>
References: <46980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46980#issuecomment-423813328
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46980&attempt_id=06f7a73d-d880-4603-be3f-c3d4f3352c0f)

Attempted: tests.pgjwt

Partial log (click to expand)
```
master: exit status 1
syncing
master: running command: sync
master: exit status 0
test script finished in 46.83s
cleaning up
killing master (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/skrp4197fi4fxjr2wgn644a28giwdl3b-vm-test-run-pgjwt
```
