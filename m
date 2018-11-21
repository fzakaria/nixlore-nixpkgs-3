From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.19.1 -> 2.19.2
Date: Wed, 21 Nov 2018 21:49:25 +0000
Message-ID: <50884.c440821523@nixpkgs.nixlore.dev>
In-Reply-To: <50884@nixpkgs.nixlore.dev>
References: <50884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50884#issuecomment-440821523
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50884&attempt_id=7fe48609-afbc-42ed-b150-130c26bd047d)

Attempted: git

Partial log (click to expand)
```
Files=832, Tests=19442, 328 wallclock secs ( 5.53 usr  0.95 sys + 320.52 cusr 311.86 csys = 638.86 CPU)
Result: PASS
make clean-except-prove-cache
make[2]: Entering directory '/build/git-2.19.2/t'
rm -f -r 'chainlinttmp'
rm -f -r 'trash directory'.* 'test-results'
rm -f -r valgrind/bin
make[2]: Leaving directory '/build/git-2.19.2/t'
make[1]: Leaving directory '/build/git-2.19.2/t'
/nix/store/y21hssfnm69kp6wxqqhjp8vsxirbyrlw-git-2.19.2
```
