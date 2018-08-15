From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ptask: remove usage of nonexistent function is_error
Date: Wed, 15 Aug 2018 09:05:50 +0000
Message-ID: <45051.c413138637@nixpkgs.nixlore.dev>
In-Reply-To: <45051@nixpkgs.nixlore.dev>
References: <45051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45051#issuecomment-413138637
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45051&attempt_id=7d8360e9-55cf-410d-b9e0-641f26bb5bd6)

Attempted: ptask

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5dv7ffjlzbm764hi2ac48m9m0jhjsswb-ptask-1.0.0
shrinking /nix/store/5dv7ffjlzbm764hi2ac48m9m0jhjsswb-ptask-1.0.0/bin/.ptask-wrapped
gzipping man pages under /nix/store/5dv7ffjlzbm764hi2ac48m9m0jhjsswb-ptask-1.0.0/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5dv7ffjlzbm764hi2ac48m9m0jhjsswb-ptask-1.0.0/bin
patching script interpreter paths in /nix/store/5dv7ffjlzbm764hi2ac48m9m0jhjsswb-ptask-1.0.0
checking for references to /build in /nix/store/5dv7ffjlzbm764hi2ac48m9m0jhjsswb-ptask-1.0.0...
/nix/store/5dv7ffjlzbm764hi2ac48m9m0jhjsswb-ptask-1.0.0
```
