From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiften: 3.0beta2 -> 4.0
Date: Fri, 23 Mar 2018 06:09:28 +0000
Message-ID: <37686.c375555104@nixpkgs.nixlore.dev>
In-Reply-To: <37686@nixpkgs.nixlore.dev>
References: <37686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37686#issuecomment-375555104
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37686&attempt_id=33ff6693-a793-4504-b44a-610bd4c97a61)

Attempted: swiften

Partial log (click to expand)
```
scons: done building targets.
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pfiq18ki0dzdd0zsbvv04sppr4f28fl5-swiften-4.0
shrinking /nix/store/pfiq18ki0dzdd0zsbvv04sppr4f28fl5-swiften-4.0/bin/swiften-config
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pfiq18ki0dzdd0zsbvv04sppr4f28fl5-swiften-4.0/lib  /nix/store/pfiq18ki0dzdd0zsbvv04sppr4f28fl5-swiften-4.0/bin
patching script interpreter paths in /nix/store/pfiq18ki0dzdd0zsbvv04sppr4f28fl5-swiften-4.0
checking for references to /tmp/nix-build-swiften-4.0.drv-0 in /nix/store/pfiq18ki0dzdd0zsbvv04sppr4f28fl5-swiften-4.0...
/nix/store/pfiq18ki0dzdd0zsbvv04sppr4f28fl5-swiften-4.0
```
