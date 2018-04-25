From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: 2.16.3 -> 2.17.0, again, installCheck
Date: Wed, 25 Apr 2018 01:54:44 +0000
Message-ID: <39461.c384136169@nixpkgs.nixlore.dev>
In-Reply-To: <39461@nixpkgs.nixlore.dev>
References: <39461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39461#issuecomment-384136169
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39461&attempt_id=1e3f0af5-42d5-4830-92d6-cb364a611300)

Attempted: git

Partial log (click to expand)
```
All tests successful.
Files=801, Tests=18583, 372 wallclock secs ( 4.34 usr  0.95 sys + 256.52 cusr 255.69 csys = 517.50 CPU)
Result: PASS
make clean-except-prove-cache
make[2]: Entering directory '/build/git-2.17.0/t'
rm -f -r 'trash directory'.* 'test-results'
rm -f -r valgrind/bin
make[2]: Leaving directory '/build/git-2.17.0/t'
make[1]: Leaving directory '/build/git-2.17.0/t'
/nix/store/c9czw03iykw9x3lmfcrskrnbrk10mzhc-git-2.17.0
```
