From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lensfun: 0.3.2 -> 0.3.95
Date: Sat, 18 Aug 2018 01:16:14 +0000
Message-ID: <43754.c414022023@nixpkgs.nixlore.dev>
In-Reply-To: <43754@nixpkgs.nixlore.dev>
References: <43754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43754#issuecomment-414022023
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43754&attempt_id=0a98019a-46f3-4540-aaaa-4b46603e1a29)

Attempted: lensfun

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fa61pw4zqvjxylccvlp1jgga6li81l9l-lensfun-0.3.95
shrinking /nix/store/fa61pw4zqvjxylccvlp1jgga6li81l9l-lensfun-0.3.95/lib/liblensfun.so.0.3.95
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fa61pw4zqvjxylccvlp1jgga6li81l9l-lensfun-0.3.95/lib  /nix/store/fa61pw4zqvjxylccvlp1jgga6li81l9l-lensfun-0.3.95/bin
patching script interpreter paths in /nix/store/fa61pw4zqvjxylccvlp1jgga6li81l9l-lensfun-0.3.95
/nix/store/fa61pw4zqvjxylccvlp1jgga6li81l9l-lensfun-0.3.95/bin/g-lensfun-update-data: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/fa61pw4zqvjxylccvlp1jgga6li81l9l-lensfun-0.3.95...
/nix/store/fa61pw4zqvjxylccvlp1jgga6li81l9l-lensfun-0.3.95
```
