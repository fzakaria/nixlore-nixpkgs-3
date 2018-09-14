From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findutils: disable a bogus test
Date: Fri, 14 Sep 2018 18:50:19 +0000
Message-ID: <46666.c421451449@nixpkgs.nixlore.dev>
In-Reply-To: <46666@nixpkgs.nixlore.dev>
References: <46666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46666#issuecomment-421451449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46666&attempt_id=aa0cf8ef-9b85-428f-b8f6-2ac2d7917958)

Attempted: findutils

Partial log (click to expand)
```
shrinking /nix/store/0fpghk30dwzqnwdhgaan07fzkr45c4wk-findutils-4.6.0/bin/xargs
shrinking /nix/store/0fpghk30dwzqnwdhgaan07fzkr45c4wk-findutils-4.6.0/bin/find
gzipping man pages under /nix/store/0fpghk30dwzqnwdhgaan07fzkr45c4wk-findutils-4.6.0/share/man/
strip is /nix/store/8zbl35kgg8v7gircl3pvy9027vslll1q-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/0fpghk30dwzqnwdhgaan07fzkr45c4wk-findutils-4.6.0/libexec  /nix/store/0fpghk30dwzqnwdhgaan07fzkr45c4wk-findutils-4.6.0/bin
checking for references to /build in /nix/store/0fpghk30dwzqnwdhgaan07fzkr45c4wk-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/g12918hkackdni1qbz8qv68x2gb5lmz4-findutils-4.6.0-info
strip is /nix/store/8zbl35kgg8v7gircl3pvy9027vslll1q-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/g12918hkackdni1qbz8qv68x2gb5lmz4-findutils-4.6.0-info...
/nix/store/0fpghk30dwzqnwdhgaan07fzkr45c4wk-findutils-4.6.0
```
