From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.18.0 -> 2.18.1 (CVE-2018-17456)
Date: Fri, 05 Oct 2018 19:04:48 +0000
Message-ID: <47925.c427468545@nixpkgs.nixlore.dev>
In-Reply-To: <47925@nixpkgs.nixlore.dev>
References: <47925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47925#issuecomment-427468545
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47925&attempt_id=e6ec918d-2610-4ea3-a9cf-c0eab8c7a6c0)

Attempted: git

Partial log (click to expand)
```
All tests successful.
Files=817, Tests=19075, 204 wallclock secs ( 5.10 usr  0.84 sys + 268.96 cusr 262.64 csys = 537.54 CPU)
Result: PASS
make clean-except-prove-cache
make[2]: Entering directory '/build/git-2.18.1/t'
rm -f -r 'trash directory'.* 'test-results'
rm -f -r valgrind/bin
make[2]: Leaving directory '/build/git-2.18.1/t'
make[1]: Leaving directory '/build/git-2.18.1/t'
/nix/store/3dm45p4sgba9g8lk6pza40sl2rhnzghx-git-2.18.1
```
