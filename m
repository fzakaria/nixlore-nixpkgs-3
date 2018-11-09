From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nscd: disable by default
Date: Fri, 09 Nov 2018 17:42:04 +0000
Message-ID: <50042.c437437615@nixpkgs.nixlore.dev>
In-Reply-To: <50042@nixpkgs.nixlore.dev>
References: <50042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50042#issuecomment-437437615
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50042&attempt_id=542ce2fe-f426-406c-adfa-8f5aa5f39520)

Attempted: tests.networking, tests.nsd

The following builds were skipped because they don't evaluate on x86_64-linux: tests.avahi

Partial log (click to expand)
```
clientv6: exit status 0
2 out of 2 tests succeeded
test script finished in 36.66s
cleaning up
killing server (pid 597)
killing clientv4 (pid 609)
killing clientv6 (pid 621)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/qnh1wy07m30bkwsamw45r2g0snmv9qab-vm-test-run-nsd
```
