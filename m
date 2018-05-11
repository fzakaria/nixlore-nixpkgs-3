From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mesos: fix non-deterministic service and test failure
Date: Fri, 11 May 2018 19:01:56 +0000
Message-ID: <40373.c388456496@nixpkgs.nixlore.dev>
In-Reply-To: <40373@nixpkgs.nixlore.dev>
References: <40373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40373#issuecomment-388456496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40373&attempt_id=af83aa73-482c-4077-818b-b433883f1b49)

Attempted: tests.mesos

Partial log (click to expand)
```
slave: exit status 0
master: running command: sync
master: exit status 0
test script finished in 33.51s
cleaning up
killing slave (pid 593)
killing master (pid 605)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/qx6a946nmdqs95kvw0b6px09ir7977sn-vm-test-run-mesos
```
