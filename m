From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.19.0 -> 2.19.1, security fix
Date: Fri, 05 Oct 2018 20:01:40 +0000
Message-ID: <47928.c427482715@nixpkgs.nixlore.dev>
In-Reply-To: <47928@nixpkgs.nixlore.dev>
References: <47928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47928#issuecomment-427482715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47928&attempt_id=d300c925-cc8b-4bc0-a557-12950a5dcb27)

Attempted: git

Partial log (click to expand)
```
Files=828, Tests=19376, 230 wallclock secs ( 5.54 usr  0.92 sys + 321.29 cusr 308.73 csys = 636.48 CPU)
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
