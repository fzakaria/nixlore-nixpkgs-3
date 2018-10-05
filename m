From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.18.0 -> 2.18.1 (CVE-2018-17456)
Date: Fri, 05 Oct 2018 19:01:42 +0000
Message-ID: <47925.c427467710@nixpkgs.nixlore.dev>
In-Reply-To: <47925@nixpkgs.nixlore.dev>
References: <47925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47925#issuecomment-427467710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47925&attempt_id=a2f8af88-0f7d-4e83-8fbf-1c412daf5a70)

Attempted: git

Partial log (click to expand)
```
All tests successful.
Files=817, Tests=19075, 86 wallclock secs ( 9.18 usr 31.86 sys + 535.85 cusr 2935.72 csys = 3512.61 CPU)
Result: PASS
make clean-except-prove-cache
make[2]: Entering directory '/build/git-2.18.1/t'
rm -f -r 'trash directory'.* 'test-results'
rm -f -r valgrind/bin
make[2]: Leaving directory '/build/git-2.18.1/t'
make[1]: Leaving directory '/build/git-2.18.1/t'
/nix/store/9x3gqwzrhg11pcazl2wnr2qf7bklj5y9-git-2.18.1
```
