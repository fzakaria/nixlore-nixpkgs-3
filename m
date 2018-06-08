From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.89.4 -> 2.107.3
Date: Fri, 08 Jun 2018 23:15:37 +0000
Message-ID: <41618.c395916979@nixpkgs.nixlore.dev>
In-Reply-To: <41618@nixpkgs.nixlore.dev>
References: <41618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41618#issuecomment-395916979
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41618&attempt_id=817fd259-3741-4208-b538-754315bbd5d9)

Attempted: tests.jenkins

Partial log (click to expand)
```
master: exit status 0
test script finished in 50.18s
cleaning up
killing slave (pid 593)
killing master (pid 605)
0jenkins users
0jenkins users
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/sn132ddrm2cpyp2x3qd94qfq6sr8fxzm-vm-test-run-jenkins
```
