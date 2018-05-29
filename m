From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.17.0 -> 2.17.1
Date: Tue, 29 May 2018 22:19:57 +0000
Message-ID: <41223.c392966192@nixpkgs.nixlore.dev>
In-Reply-To: <41223@nixpkgs.nixlore.dev>
References: <41223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41223#issuecomment-392966192
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41223&attempt_id=ff7567c7-b7d3-495f-8cde-64a388425060)

Attempted: git

Partial log (click to expand)
```
All tests successful.
Files=802, Tests=18597, 191 wallclock secs ( 4.90 usr  0.99 sys + 260.37 cusr 254.18 csys = 520.44 CPU)
Result: PASS
make clean-except-prove-cache
make[2]: Entering directory '/build/git-2.17.1/t'
rm -f -r 'trash directory'.* 'test-results'
rm -f -r valgrind/bin
make[2]: Leaving directory '/build/git-2.17.1/t'
make[1]: Leaving directory '/build/git-2.17.1/t'
/nix/store/jzjg4p0vrhsv0q9jpppxmp0xpdlfy78a-git-2.17.1
```
