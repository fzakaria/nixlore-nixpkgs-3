From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.19.1 -> 2.19.2
Date: Wed, 21 Nov 2018 21:49:04 +0000
Message-ID: <50884.c440821405@nixpkgs.nixlore.dev>
In-Reply-To: <50884@nixpkgs.nixlore.dev>
References: <50884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50884#issuecomment-440821405
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50884&attempt_id=632b1777-d5df-41ff-bb99-08da97616c0a)

Attempted: git

Partial log (click to expand)
```
Files=832, Tests=19442, 183 wallclock secs (11.09 usr 39.04 sys + 642.39 cusr 4576.63 csys = 5269.15 CPU)
Result: PASS
make clean-except-prove-cache
make[2]: Entering directory '/build/git-2.19.2/t'
rm -f -r 'chainlinttmp'
rm -f -r 'trash directory'.* 'test-results'
rm -f -r valgrind/bin
make[2]: Leaving directory '/build/git-2.19.2/t'
make[1]: Leaving directory '/build/git-2.19.2/t'
/nix/store/nm1gv6f5ab536j95cg3b6zy8s75w007s-git-2.19.2
```
