From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.121.2 -> 2.138.1
Date: Fri, 14 Sep 2018 13:05:06 +0000
Message-ID: <46642.c421352021@nixpkgs.nixlore.dev>
In-Reply-To: <46642@nixpkgs.nixlore.dev>
References: <46642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46642#issuecomment-421352021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46642&attempt_id=104d46de-0720-4f41-aabb-b86372bb01ee)

Attempted: tests.jenkins

Partial log (click to expand)
```
slave: exit status 0
test script finished in 32.01s
cleaning up
killing master (pid 597)
killing slave (pid 609)
0jenkins users
0jenkins users
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/j37x3357jw1kmds1rg4dggnph5610n6f-vm-test-run-jenkins
```
