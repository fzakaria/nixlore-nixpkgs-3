From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.ClusterSSH: init at 4.13.2
Date: Thu, 15 Nov 2018 19:31:08 +0000
Message-ID: <48857.c439162090@nixpkgs.nixlore.dev>
In-Reply-To: <48857@nixpkgs.nixlore.dev>
References: <48857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48857#issuecomment-439162090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48857&attempt_id=2ac945f0-c58c-4fe3-873f-7c89b45082b4)

Attempted: perlPackages.ClusterSSH

Partial log (click to expand)
```
  TODO passed:   160-163, 168-171
t/30cluster.t   (Wstat: 512 Tests: 59 Failed: 0)
  Non-zero exit status: 2
  Parse errors: No plan found in TAP output
Files=16, Tests=1916, 11 wallclock secs ( 0.23 usr  0.09 sys +  8.08 cusr  2.26 csys = 10.66 CPU)
Result: FAIL
Failed 1/16 test programs. 0/1916 subtests failed.
make: *** [Makefile:1025: test_dynamic] Error 255
builder for '/nix/store/csp92ks9w95rm3p9pkl60w9qsdq9bc33-perl5.28.0-App-ClusterSSH-4.13.2.drv' failed with exit code 2
error: build of '/nix/store/csp92ks9w95rm3p9pkl60w9qsdq9bc33-perl5.28.0-App-ClusterSSH-4.13.2.drv' failed
```
