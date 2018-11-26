From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: 2.3.3 -> 2.3.4, dovecot_pigeonhole: 0.5.3 -> 0.5.4
Date: Mon, 26 Nov 2018 15:26:47 +0000
Message-ID: <50986.c441678421@nixpkgs.nixlore.dev>
In-Reply-To: <50986@nixpkgs.nixlore.dev>
References: <50986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50986#issuecomment-441678421
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50986&attempt_id=67e2b0e3-7f5a-43ca-9a85-8cab4d612ab0)

Attempted: nixosTests.dovecot

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 31.95s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/zl3l6m8sv9i33gsjrbvsyycnlrzh5dy9-vm-test-run-dovecot
```
