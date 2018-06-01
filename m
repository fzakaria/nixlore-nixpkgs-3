From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] barrier: init at 2.1.1
Date: Fri, 01 Jun 2018 21:16:44 +0000
Message-ID: <41287.c394011338@nixpkgs.nixlore.dev>
In-Reply-To: <41287@nixpkgs.nixlore.dev>
References: <41287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41287#issuecomment-394011338
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41287&attempt_id=b21c2d85-82bf-4969-8562-587512f2377d)

Attempted: barrier

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/7yjik7l9lg1k2d7c33n1ifvyh9vdap45-barrier-2.1.1
shrinking /nix/store/7yjik7l9lg1k2d7c33n1ifvyh9vdap45-barrier-2.1.1/bin/barrier
shrinking /nix/store/7yjik7l9lg1k2d7c33n1ifvyh9vdap45-barrier-2.1.1/bin/barrierc
shrinking /nix/store/7yjik7l9lg1k2d7c33n1ifvyh9vdap45-barrier-2.1.1/bin/barriers
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7yjik7l9lg1k2d7c33n1ifvyh9vdap45-barrier-2.1.1/bin
patching script interpreter paths in /nix/store/7yjik7l9lg1k2d7c33n1ifvyh9vdap45-barrier-2.1.1
checking for references to /build in /nix/store/7yjik7l9lg1k2d7c33n1ifvyh9vdap45-barrier-2.1.1...
postPatchMkspecs
/nix/store/7yjik7l9lg1k2d7c33n1ifvyh9vdap45-barrier-2.1.1
```
