From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.19.0 -> 2.19.1 (CVE-2018-17456)
Date: Fri, 05 Oct 2018 18:58:20 +0000
Message-ID: <47924.c427466739@nixpkgs.nixlore.dev>
In-Reply-To: <47924@nixpkgs.nixlore.dev>
References: <47924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47924#issuecomment-427466739
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47924&attempt_id=6355167d-77d3-4d73-8cbb-017bc05ef2d8)

Attempted: git

Partial log (click to expand)
```
Files=828, Tests=19376, 101 wallclock secs ( 9.25 usr 39.04 sys + 628.17 cusr 3622.79 csys = 4299.25 CPU)
Result: PASS
make clean-except-prove-cache
make[2]: Entering directory '/build/git-2.19.1/t'
rm -f -r 'chainlinttmp'
rm -f -r 'trash directory'.* 'test-results'
rm -f -r valgrind/bin
make[2]: Leaving directory '/build/git-2.19.1/t'
make[1]: Leaving directory '/build/git-2.19.1/t'
/nix/store/0dknj09953xbmipxw13j53ny1vjbcil8-git-2.19.1
```
