From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql57: 5.7.22 -> 5.7.23
Date: Thu, 09 Aug 2018 18:26:21 +0000
Message-ID: <44740.c411852393@nixpkgs.nixlore.dev>
In-Reply-To: <44740@nixpkgs.nixlore.dev>
References: <44740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44740#issuecomment-411852393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44740&attempt_id=ca8ed651-d1ce-46b0-8def-cd287b69b0eb)

Attempted: tests.mysql

Partial log (click to expand)
```
master: exit status 1
syncing
master: running command: sync
master: exit status 0
test script finished in 11.49s
cleaning up
killing master (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/vv1f103yqfjd2yz3ysxlpx45q56kyqds-vm-test-run-mysql
```
