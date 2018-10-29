From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.trueskill: init at 0.4.5
Date: Mon, 29 Oct 2018 02:27:40 +0000
Message-ID: <49342.c433769736@nixpkgs.nixlore.dev>
In-Reply-To: <49342@nixpkgs.nixlore.dev>
References: <49342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49342#issuecomment-433769736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49342&attempt_id=db186de7-8e8c-4091-aa25-e21adeb03820)

Attempted: python2Packages.trueskill, python3Packages.trueskill

Partial log (click to expand)
```
Successfully installed trueskill-0.4.5
/build/trueskill-0.4.5
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pmyvhpimcyl4k5qfkcj2ral8hb8wbs3p-python3.6-trueskill-0.4.5
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pmyvhpimcyl4k5qfkcj2ral8hb8wbs3p-python3.6-trueskill-0.4.5/lib
patching script interpreter paths in /nix/store/pmyvhpimcyl4k5qfkcj2ral8hb8wbs3p-python3.6-trueskill-0.4.5
checking for references to /build in /nix/store/pmyvhpimcyl4k5qfkcj2ral8hb8wbs3p-python3.6-trueskill-0.4.5...
/nix/store/7bscy1sc5hwynlspicydvibkz6n0pf24-python2.7-trueskill-0.4.5
/nix/store/pmyvhpimcyl4k5qfkcj2ral8hb8wbs3p-python3.6-trueskill-0.4.5
```
