From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.19.0 -> 2.19.1 (CVE-2018-17456)
Date: Fri, 05 Oct 2018 18:59:47 +0000
Message-ID: <47924.c427467148@nixpkgs.nixlore.dev>
In-Reply-To: <47924@nixpkgs.nixlore.dev>
References: <47924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47924#issuecomment-427467148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47924&attempt_id=cce61fb4-2759-4bf1-ae79-80e71bee3a15)

Attempted: git

Partial log (click to expand)
```
Files=828, Tests=19376, 123 wallclock secs ( 7.03 usr  1.22 sys + 377.90 cusr 387.82 csys = 773.97 CPU)
Result: PASS
make clean-except-prove-cache
make[2]: Entering directory '/build/git-2.19.1/t'
rm -f -r 'chainlinttmp'
rm -f -r 'trash directory'.* 'test-results'
rm -f -r valgrind/bin
make[2]: Leaving directory '/build/git-2.19.1/t'
make[1]: Leaving directory '/build/git-2.19.1/t'
/nix/store/lslxqfdh05x3r65sh0ds580kwsd7lfj2-git-2.19.1
```
