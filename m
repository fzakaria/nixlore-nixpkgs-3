From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: optionally build gnome-keyring and libsecret credential helpers
Date: Mon, 16 Jul 2018 16:38:37 +0000
Message-ID: <43616.c405308817@nixpkgs.nixlore.dev>
In-Reply-To: <43616@nixpkgs.nixlore.dev>
References: <43616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43616#issuecomment-405308817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43616&attempt_id=6e12d857-e5fa-47c2-9e94-4ac1c2dee271)

Attempted: git

Partial log (click to expand)
```
All tests successful.
Files=802, Tests=18597, 1700 wallclock secs (11.08 usr  2.23 sys + 670.09 cusr 855.41 csys = 1538.81 CPU)
Result: PASS
make clean-except-prove-cache
make[2]: Entering directory '/build/git-2.17.1/t'
rm -f -r 'trash directory'.* 'test-results'
rm -f -r valgrind/bin
make[2]: Leaving directory '/build/git-2.17.1/t'
make[1]: Leaving directory '/build/git-2.17.1/t'
/nix/store/yp4yarn6kwr4m79kvlk7f83ic2zrj3z3-git-2.17.1
```
