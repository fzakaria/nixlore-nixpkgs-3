From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtins: init at 3.5
Date: Sat, 17 Mar 2018 15:24:30 +0000
Message-ID: <37189.c373928339@nixpkgs.nixlore.dev>
In-Reply-To: <37189@nixpkgs.nixlore.dev>
References: <37189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37189#issuecomment-373928339
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37189&attempt_id=2c4a915c-9689-4feb-9679-2ef19ca97ec9)

Attempted: libtins

Partial log (click to expand)
```
-- Installing: /nix/store/5cfcnqzcrsiqlyzz9c77sk9bl9wbgds2-libtins-3.5/lib/libtins.so.3.5
-- Installing: /nix/store/5cfcnqzcrsiqlyzz9c77sk9bl9wbgds2-libtins-3.5/lib/libtins.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5cfcnqzcrsiqlyzz9c77sk9bl9wbgds2-libtins-3.5
shrinking /nix/store/5cfcnqzcrsiqlyzz9c77sk9bl9wbgds2-libtins-3.5/lib/libtins.so.3.5
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5cfcnqzcrsiqlyzz9c77sk9bl9wbgds2-libtins-3.5/lib
patching script interpreter paths in /nix/store/5cfcnqzcrsiqlyzz9c77sk9bl9wbgds2-libtins-3.5
checking for references to /build in /nix/store/5cfcnqzcrsiqlyzz9c77sk9bl9wbgds2-libtins-3.5...
/nix/store/5cfcnqzcrsiqlyzz9c77sk9bl9wbgds2-libtins-3.5
```
