From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.19.1 -> 2.19.2
Date: Wed, 21 Nov 2018 17:32:48 +0000
Message-ID: <50884.c440749911@nixpkgs.nixlore.dev>
In-Reply-To: <50884@nixpkgs.nixlore.dev>
References: <50884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50884#issuecomment-440749911
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50884&attempt_id=2ae91722-8266-40d1-bf2e-981e21b3b518)

Attempted: git

Partial log (click to expand)
```
Files=832, Tests=19442, 343 wallclock secs ( 5.60 usr  0.88 sys + 320.56 cusr 308.38 csys = 635.42 CPU)
Result: PASS
make clean-except-prove-cache
make[2]: Entering directory '/build/git-2.19.2/t'
rm -f -r 'chainlinttmp'
rm -f -r 'trash directory'.* 'test-results'
rm -f -r valgrind/bin
make[2]: Leaving directory '/build/git-2.19.2/t'
make[1]: Leaving directory '/build/git-2.19.2/t'
/nix/store/xb4v08anwp66kbkbwjffca1bhqrhkvak-git-2.19.2
```
