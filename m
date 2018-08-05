From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: use getaddrinfo() on Linux
Date: Sun, 05 Aug 2018 17:20:30 +0000
Message-ID: <44489.c410534580@nixpkgs.nixlore.dev>
In-Reply-To: <44489@nixpkgs.nixlore.dev>
References: <44489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44489#issuecomment-410534580
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44489&attempt_id=abbf19c5-69c5-4d56-a09b-cf82e137172f)

Attempted: tests.haproxy

Partial log (click to expand)
```
machine: exit status 1
syncing
machine: running command: sync
machine: exit status 0
test script finished in 93.45s
cleaning up
killing machine (pid 631)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/9wzhry5rj0wald3cnd465qwlqkxxrc65-vm-test-run-haproxy
```
