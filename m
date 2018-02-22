From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: 3.6.10 -> 3.6.15 (and various improvements)
Date: Thu, 22 Feb 2018 12:37:21 +0000
Message-ID: <35194.c367667545@nixpkgs.nixlore.dev>
In-Reply-To: <35194@nixpkgs.nixlore.dev>
References: <35194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35194#issuecomment-367667545
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35194&attempt_id=c684fb72-a517-4e9f-84fe-85665da72f7a)

Partial log (click to expand)
```
one: exit status 1
syncing
one: running command: sync
one: exit status 0
test script finished in 21.03s
cleaning up
killing one (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-rabbitmq.drv-0/vde1.ctl': Directory not empty
/nix/store/r3bvyz5sr195a4j4yj7gzz4ygwrpfl2l-vm-test-run-rabbitmq
```
