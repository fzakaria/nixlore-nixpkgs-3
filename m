From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: optionally build gnome-keyring and libsecret credential helpers
Date: Fri, 20 Jul 2018 17:00:34 +0000
Message-ID: <43616.c406662754@nixpkgs.nixlore.dev>
In-Reply-To: <43616@nixpkgs.nixlore.dev>
References: <43616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43616#issuecomment-406662754
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43616&attempt_id=8a2f3d49-f59d-42a9-8a3e-473051100601)

Attempted: gitFull

Partial log (click to expand)
```
All tests successful.
Files=816, Tests=19219, 1870 wallclock secs (11.41 usr  2.40 sys + 765.68 cusr 927.53 csys = 1707.02 CPU)
Result: PASS
make clean-except-prove-cache
make[2]: Entering directory '/build/git-2.18.0/t'
rm -f -r 'trash directory'.* 'test-results'
rm -f -r valgrind/bin
make[2]: Leaving directory '/build/git-2.18.0/t'
make[1]: Leaving directory '/build/git-2.18.0/t'
/nix/store/5is7rb9cki1yjcarribcjr0vbmql9k70-git-2.18.0
```
