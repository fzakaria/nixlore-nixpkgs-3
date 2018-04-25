From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq: 3.6.15 -> 3.7.4
Date: Wed, 25 Apr 2018 05:15:20 +0000
Message-ID: <39466.c384163087@nixpkgs.nixlore.dev>
In-Reply-To: <39466@nixpkgs.nixlore.dev>
References: <39466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39466#issuecomment-384163087
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39466&attempt_id=7e82af3f-f275-415a-b722-f290cb3cb8a9)

Attempted: tests.rabbitmq

Partial log (click to expand)
```
one: exit status 1
syncing
one: running command: sync
one: exit status 0
test script finished in 19.68s
cleaning up
killing one (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/g6b1ji0rcab1ygnadp5g41zb087vga2j-vm-test-run-rabbitmq
```
