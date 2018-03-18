From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Deja-Vu fonts to jenkins environment and run as AWT headless
Date: Sun, 18 Mar 2018 08:40:46 +0000
Message-ID: <37297.c373981691@nixpkgs.nixlore.dev>
In-Reply-To: <37297@nixpkgs.nixlore.dev>
References: <37297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37297#issuecomment-373981691
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37297&attempt_id=377f4432-d061-4fc0-8579-c0246256c6a2)

Attempted: tests.jenkins

Partial log (click to expand)
```
master: exit status 0
test script finished in 88.85s
cleaning up
killing slave (pid 593)
killing master (pid 604)
0jenkins users
0jenkins users
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/gg97jbw6gphm0c9miz2126hwhnkn356j-vm-test-run-jenkins
```
