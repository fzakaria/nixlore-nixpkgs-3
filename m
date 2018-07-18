From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mrtg: 2.17.4 -> 2.17.7
Date: Wed, 18 Jul 2018 17:38:08 +0000
Message-ID: <43750.c406014306@nixpkgs.nixlore.dev>
In-Reply-To: <43750@nixpkgs.nixlore.dev>
References: <43750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43750#issuecomment-406014306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43750&attempt_id=ab3093a7-6e0b-448b-837d-a2b621a7e018)

Attempted: mrtg

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z98iwkh7ssryqnqw3a7hxyy5qccgmhnq-mrtg-2.17.7
shrinking /nix/store/z98iwkh7ssryqnqw3a7hxyy5qccgmhnq-mrtg-2.17.7/bin/rateup
gzipping man pages under /nix/store/z98iwkh7ssryqnqw3a7hxyy5qccgmhnq-mrtg-2.17.7/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z98iwkh7ssryqnqw3a7hxyy5qccgmhnq-mrtg-2.17.7/lib  /nix/store/z98iwkh7ssryqnqw3a7hxyy5qccgmhnq-mrtg-2.17.7/bin
patching script interpreter paths in /nix/store/z98iwkh7ssryqnqw3a7hxyy5qccgmhnq-mrtg-2.17.7
/nix/store/z98iwkh7ssryqnqw3a7hxyy5qccgmhnq-mrtg-2.17.7/bin/mrtg-traffic-sum: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/pngyllkbhkjvbkmwg1k6nhf1mx9775w6-perl-5.24.4/bin/perl -w"
checking for references to /build in /nix/store/z98iwkh7ssryqnqw3a7hxyy5qccgmhnq-mrtg-2.17.7...
/nix/store/z98iwkh7ssryqnqw3a7hxyy5qccgmhnq-mrtg-2.17.7
```
