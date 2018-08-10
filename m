From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl/tk: 8.6.6 -> 8.6.8 and create library symlink
Date: Fri, 10 Aug 2018 03:58:49 +0000
Message-ID: <35069.c411968407@nixpkgs.nixlore.dev>
In-Reply-To: <35069@nixpkgs.nixlore.dev>
References: <35069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35069#issuecomment-411968407
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35069&attempt_id=f5699cef-c716-464c-8fd1-5d9d4bca7bde)

Attempted: gitAndTools.gitFull

Partial log (click to expand)
```
All tests successful.
Files=816, Tests=19219, 124 wallclock secs ( 6.83 usr  1.23 sys + 332.81 cusr 343.60 csys = 684.47 CPU)
Result: PASS
make clean-except-prove-cache
make[2]: Entering directory '/build/git-2.18.0/t'
rm -f -r 'trash directory'.* 'test-results'
rm -f -r valgrind/bin
make[2]: Leaving directory '/build/git-2.18.0/t'
make[1]: Leaving directory '/build/git-2.18.0/t'
/nix/store/nxl6dsxqs3hi7qvp9b362a3is5zgwjip-git-2.18.0
```
