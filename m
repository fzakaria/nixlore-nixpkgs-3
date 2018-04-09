From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tachyon: Add support for jpeg, png, more platforms
Date: Mon, 09 Apr 2018 12:00:55 +0000
Message-ID: <38119.c379727703@nixpkgs.nixlore.dev>
In-Reply-To: <38119@nixpkgs.nixlore.dev>
References: <38119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38119#issuecomment-379727703
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38119&attempt_id=2d799133-9dc3-41aa-960f-ea27622f710c)

Attempted: tachyon

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g38w75zvvvpr112rxgvkk3z639j7zmp2-tachyon-0.99b2
shrinking /nix/store/g38w75zvvvpr112rxgvkk3z639j7zmp2-tachyon-0.99b2/bin/tachyon
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g38w75zvvvpr112rxgvkk3z639j7zmp2-tachyon-0.99b2/lib  /nix/store/g38w75zvvvpr112rxgvkk3z639j7zmp2-tachyon-0.99b2/bin
patching script interpreter paths in /nix/store/g38w75zvvvpr112rxgvkk3z639j7zmp2-tachyon-0.99b2
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /tmp/nix-build-tachyon-0.99b2.drv-0 in /nix/store/g38w75zvvvpr112rxgvkk3z639j7zmp2-tachyon-0.99b2...
```
