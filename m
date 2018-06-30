From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hadoop: add hadoop module (hdfs, yarn)
Date: Sat, 30 Jun 2018 22:32:26 +0000
Message-ID: <41381.c401570280@nixpkgs.nixlore.dev>
In-Reply-To: <41381@nixpkgs.nixlore.dev>
References: <41381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41381#issuecomment-401570280
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41381&attempt_id=b6b6aa90-fb19-47d3-8034-b5e908249c93)

Attempted: tests.hadoop.yarn, tests.hadoop.hdfs

Partial log (click to expand)
```
nodemanager: running command: sync
nodemanager: exit status 0
test script finished in 82.86s
cleaning up
killing resourcemanager (pid 593)
killing nodemanager (pid 605)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/zfrax2xhppyl9jyjgjqq2z05d4g886lm-vm-test-run-unnamed
/nix/store/8h9wmr51m5044xwrx7sn0gqln9fl4lc3-vm-test-run-unnamed
```
