From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.107.3 -> 2.121.2
Date: Wed, 01 Aug 2018 13:18:50 +0000
Message-ID: <43936.c409571520@nixpkgs.nixlore.dev>
In-Reply-To: <43936@nixpkgs.nixlore.dev>
References: <43936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43936#issuecomment-409571520
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43936&attempt_id=c7f17282-2421-4da9-b22e-88dec82a57c7)

Attempted: tests.jenkins

Partial log (click to expand)
```
master: exit status 0
test script finished in 26.19s
cleaning up
killing slave (pid 600)
killing master (pid 612)
0jenkins users
0jenkins users
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/7lndk5vzhfnrc6lmnsqm6xp117nrlkb7-vm-test-run-jenkins
```
