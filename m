From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: optionally build gnome-keyring and libsecret credential helpers
Date: Fri, 20 Jul 2018 16:15:36 +0000
Message-ID: <43616.c406649527@nixpkgs.nixlore.dev>
In-Reply-To: <43616@nixpkgs.nixlore.dev>
References: <43616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43616#issuecomment-406649527
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43616&attempt_id=02587be0-9d02-4532-a1b7-7f213befae25)

Attempted: gitFull

Partial log (click to expand)
```
All tests successful.
Files=816, Tests=19219, 277 wallclock secs (90.56 usr 17.60 sys + 3071.82 cusr 7853.25 csys = 11033.23 CPU)
Result: PASS
make clean-except-prove-cache
make[2]: Entering directory '/build/git-2.18.0/t'
rm -f -r 'trash directory'.* 'test-results'
rm -f -r valgrind/bin
make[2]: Leaving directory '/build/git-2.18.0/t'
make[1]: Leaving directory '/build/git-2.18.0/t'
/nix/store/0kjzqvh05ll90iq61gmxlc3prvny845c-git-2.18.0
```
