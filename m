From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: optionally build gnome-keyring and libsecret credential helpers
Date: Wed, 18 Jul 2018 10:30:14 +0000
Message-ID: <43616.c405886353@nixpkgs.nixlore.dev>
In-Reply-To: <43616@nixpkgs.nixlore.dev>
References: <43616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43616#issuecomment-405886353
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43616&attempt_id=f400f586-5e15-4a1f-af01-b3d84f912b34)

Attempted: gitFull

Partial log (click to expand)
```
All tests successful.
Files=816, Tests=19219, 218 wallclock secs ( 5.11 usr  0.95 sys + 287.14 cusr 277.36 csys = 570.56 CPU)
Result: PASS
make clean-except-prove-cache
make[2]: Entering directory '/build/git-2.18.0/t'
rm -f -r 'trash directory'.* 'test-results'
rm -f -r valgrind/bin
make[2]: Leaving directory '/build/git-2.18.0/t'
make[1]: Leaving directory '/build/git-2.18.0/t'
/nix/store/402f8v55m63n0qnxj58m4imbvc0z5xqs-git-2.18.0
```
