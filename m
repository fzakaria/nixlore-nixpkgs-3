From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urn: init at 0.7.1
Date: Mon, 28 May 2018 19:52:48 +0000
Message-ID: <40611.c392594114@nixpkgs.nixlore.dev>
In-Reply-To: <40611@nixpkgs.nixlore.dev>
References: <40611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40611#issuecomment-392594114
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40611&attempt_id=625f088c-0e35-4455-bde7-09340eeffaf3)

Attempted: urn

Partial log (click to expand)
```
lua bin/urn.lua urn/cli.lisp -o bin/urn.lua -O2 --plugin plugins/fold-defgeneric.lisp --plugin plugins/fold-bool.lisp --shebang --chmod
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l6ncrhmbbmizrs4jxjjxrazqfva7wggp-urn-0.7.1
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l6ncrhmbbmizrs4jxjjxrazqfva7wggp-urn-0.7.1/lib  /nix/store/l6ncrhmbbmizrs4jxjjxrazqfva7wggp-urn-0.7.1/bin
patching script interpreter paths in /nix/store/l6ncrhmbbmizrs4jxjjxrazqfva7wggp-urn-0.7.1
/nix/store/l6ncrhmbbmizrs4jxjjxrazqfva7wggp-urn-0.7.1/bin/.urn-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/4wj0sgz6ihivrq8y381i16wzqrmmy6p1-urn-rt-0.7.1/bin/lua"
checking for references to /build in /nix/store/l6ncrhmbbmizrs4jxjjxrazqfva7wggp-urn-0.7.1...
/nix/store/l6ncrhmbbmizrs4jxjjxrazqfva7wggp-urn-0.7.1
```
