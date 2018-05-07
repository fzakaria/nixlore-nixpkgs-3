From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean: 3.3.0 -> 3.4.1
Date: Mon, 07 May 2018 09:43:17 +0000
Message-ID: <40093.c387014331@nixpkgs.nixlore.dev>
In-Reply-To: <40093@nixpkgs.nixlore.dev>
References: <40093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40093#issuecomment-387014331
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40093&attempt_id=a7f4a649-fbaf-4e4d-af8b-bcb03a51e358)

Attempted: lean

Partial log (click to expand)
```
-- Installing: /nix/store/x50ff9jczx7hg2jr1sn8yrlzghlxvazs-lean-3.4.1/include/lean_parser.h
-- Installing: /nix/store/x50ff9jczx7hg2jr1sn8yrlzghlxvazs-lean-3.4.1/include/lean_string.h
-- Installing: /nix/store/x50ff9jczx7hg2jr1sn8yrlzghlxvazs-lean-3.4.1/include/lean_type_checker.h
-- Installing: /nix/store/x50ff9jczx7hg2jr1sn8yrlzghlxvazs-lean-3.4.1/include/lean_univ.h
-- Installing: /nix/store/x50ff9jczx7hg2jr1sn8yrlzghlxvazs-lean-3.4.1/bin/lean
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/x50ff9jczx7hg2jr1sn8yrlzghlxvazs-lean-3.4.1/lib  /nix/store/x50ff9jczx7hg2jr1sn8yrlzghlxvazs-lean-3.4.1/bin
patching script interpreter paths in /nix/store/x50ff9jczx7hg2jr1sn8yrlzghlxvazs-lean-3.4.1
/nix/store/x50ff9jczx7hg2jr1sn8yrlzghlxvazs-lean-3.4.1/bin/leanpkg: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
```
