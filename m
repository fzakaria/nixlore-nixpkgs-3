From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release.nix: run test for pgjwt
Date: Sat, 22 Sep 2018 18:40:20 +0000
Message-ID: <47181.c423764631@nixpkgs.nixlore.dev>
In-Reply-To: <47181@nixpkgs.nixlore.dev>
References: <47181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47181#issuecomment-423764631
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47181&attempt_id=7c82426b-2cb4-4058-a2d8-c1188071aa2a)

Attempted: tests.pgjwt

Partial log (click to expand)
```
master: exit status 1
syncing
master: running command: sync
master: exit status 0
test script finished in 27.91s
cleaning up
killing master (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/6iymwhmvziam30cb051hh5ygx7pxa3s5-vm-test-run-pgjwt
```
