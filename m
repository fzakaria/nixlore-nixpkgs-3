From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.2.4 -> 5.3.1
Date: Wed, 17 Oct 2018 15:35:03 +0000
Message-ID: <48631.c430677718@nixpkgs.nixlore.dev>
In-Reply-To: <48631@nixpkgs.nixlore.dev>
References: <48631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48631#issuecomment-430677718
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48631&attempt_id=27f4eb56-bbec-4e0a-8770-2490fb1fa008)

Attempted: tests.grafana

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 25.24s
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/ldlgf4zy6ghc1manhcr5i5597my643j7-vm-test-run-grafana
```
