From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.2.6 -> 2.2.7
Date: Thu, 03 May 2018 08:56:53 +0000
Message-ID: <39911.c386231269@nixpkgs.nixlore.dev>
In-Reply-To: <39911@nixpkgs.nixlore.dev>
References: <39911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39911#issuecomment-386231269
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39911&attempt_id=8d56103c-459f-4f5a-ac22-ce680ef1fdc6)

Attempted: gnupg

Partial log (click to expand)
```
shrinking /nix/store/vlbpk1xb3lyv0fj3azzd1n5igi9g1x9b-gnupg-2.2.7/libexec/gpg-check-pattern
shrinking /nix/store/vlbpk1xb3lyv0fj3azzd1n5igi9g1x9b-gnupg-2.2.7/libexec/dirmngr_ldap
gzipping man pages under /nix/store/vlbpk1xb3lyv0fj3azzd1n5igi9g1x9b-gnupg-2.2.7/share/man/
strip is /nix/store/33a7q61ava6s0i9vfg7j51fsaa1nbkn1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vlbpk1xb3lyv0fj3azzd1n5igi9g1x9b-gnupg-2.2.7/lib  /nix/store/vlbpk1xb3lyv0fj3azzd1n5igi9g1x9b-gnupg-2.2.7/libexec  /nix/store/vlbpk1xb3lyv0fj3azzd1n5igi9g1x9b-gnupg-2.2.7/bin  /nix/store/vlbpk1xb3lyv0fj3azzd1n5igi9g1x9b-gnupg-2.2.7/sbin
patching script interpreter paths in /nix/store/vlbpk1xb3lyv0fj3azzd1n5igi9g1x9b-gnupg-2.2.7
/nix/store/vlbpk1xb3lyv0fj3azzd1n5igi9g1x9b-gnupg-2.2.7/sbin/applygnupgdefaults: interpreter directive changed from "/bin/sh" to "/nix/store/b1almrqikszy73hblscymci069ijjql0-bash-4.4-p19/bin/sh"
/nix/store/vlbpk1xb3lyv0fj3azzd1n5igi9g1x9b-gnupg-2.2.7/sbin/addgnupghome: interpreter directive changed from "/bin/sh" to "/nix/store/b1almrqikszy73hblscymci069ijjql0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/vlbpk1xb3lyv0fj3azzd1n5igi9g1x9b-gnupg-2.2.7...
moving /nix/store/vlbpk1xb3lyv0fj3azzd1n5igi9g1x9b-gnupg-2.2.7/sbin/* to /nix/store/vlbpk1xb3lyv0fj3azzd1n5igi9g1x9b-gnupg-2.2.7/bin
```
