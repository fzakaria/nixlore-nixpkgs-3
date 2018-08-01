From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termite: factor wrapper out into its own file
Date: Wed, 01 Aug 2018 14:07:04 +0000
Message-ID: <43691.c409587217@nixpkgs.nixlore.dev>
In-Reply-To: <43691@nixpkgs.nixlore.dev>
References: <43691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43691#issuecomment-409587217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43691&attempt_id=9b8ebec0-9a6b-42b0-b364-dec475aa0f4c)

Attempted: termite

Partial log (click to expand)
```
gzipping man pages under /nix/store/6dv5hf5gcsgj1i5kdb9k9klqwwmra561-termite-13/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6dv5hf5gcsgj1i5kdb9k9klqwwmra561-termite-13/bin
patching script interpreter paths in /nix/store/6dv5hf5gcsgj1i5kdb9k9klqwwmra561-termite-13
checking for references to /build in /nix/store/6dv5hf5gcsgj1i5kdb9k9klqwwmra561-termite-13...
shrinking RPATHs of ELF executables and libraries in /nix/store/a2d52mxzrcyqa7dd5wz6kyw4dr21mz66-termite-13-terminfo
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/a2d52mxzrcyqa7dd5wz6kyw4dr21mz66-termite-13-terminfo
checking for references to /build in /nix/store/a2d52mxzrcyqa7dd5wz6kyw4dr21mz66-termite-13-terminfo...
/nix/store/6dv5hf5gcsgj1i5kdb9k9klqwwmra561-termite-13
```
