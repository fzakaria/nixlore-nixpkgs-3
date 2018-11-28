From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.8.1 -> 4.8.3
Date: Wed, 28 Nov 2018 04:25:32 +0000
Message-ID: <51162.c442315199@nixpkgs.nixlore.dev>
In-Reply-To: <51162@nixpkgs.nixlore.dev>
References: <51162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51162#issuecomment-442315199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51162&attempt_id=74f420b5-ee4d-4894-a268-f0b36754113f)

Attempted: z3

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/sv81rgrpxqcwvv8swj9v3ybrll6dp1v8-z3-4.8.3-dev
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/sv81rgrpxqcwvv8swj9v3ybrll6dp1v8-z3-4.8.3-dev
checking for references to /build in /nix/store/sv81rgrpxqcwvv8swj9v3ybrll6dp1v8-z3-4.8.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/7b6gxw8kqml8zgx72d7gky5yrvj0lrcl-z3-4.8.3-python
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7b6gxw8kqml8zgx72d7gky5yrvj0lrcl-z3-4.8.3-python/lib
patching script interpreter paths in /nix/store/7b6gxw8kqml8zgx72d7gky5yrvj0lrcl-z3-4.8.3-python
checking for references to /build in /nix/store/7b6gxw8kqml8zgx72d7gky5yrvj0lrcl-z3-4.8.3-python...
/nix/store/gkil03zsp0wgk1dp9ji2ypvpm1vm839c-z3-4.8.3
```
