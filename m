From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Automatic DNSSEC signatures & key schedule for nsd
Date: Sat, 21 Apr 2018 20:08:57 +0000
Message-ID: <31724.c383326252@nixpkgs.nixlore.dev>
In-Reply-To: <31724@nixpkgs.nixlore.dev>
References: <31724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31724#issuecomment-383326252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.31724&attempt_id=42a2b85f-413b-41c2-a5b1-5ccca1072240)

Attempted: tests.nsd

Partial log (click to expand)
```
clientv6: exit status 0
2 out of 2 tests succeeded
test script finished in 23.37s
cleaning up
killing server (pid 593)
killing clientv4 (pid 603)
killing clientv6 (pid 615)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/68yicbp3r8y0wvgjry2nmwnz6njhplx2-vm-test-run-nsd
```
