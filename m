From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: 0.2 -> 0.3
Date: Sat, 30 Jun 2018 13:02:10 +0000
Message-ID: <42816.c401539879@nixpkgs.nixlore.dev>
In-Reply-To: <42816@nixpkgs.nixlore.dev>
References: <42816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42816#issuecomment-401539879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42816&attempt_id=34156081-a600-4ba1-93f4-4226c7897b5b)

Attempted: iwd

Partial log (click to expand)
```
wrapping `/nix/store/jw5xx8dbi1113kzbqm3phkscxak4dkag-iwd-0.3/bin/connect-network'...
shrinking RPATHs of ELF executables and libraries in /nix/store/jw5xx8dbi1113kzbqm3phkscxak4dkag-iwd-0.3
shrinking /nix/store/jw5xx8dbi1113kzbqm3phkscxak4dkag-iwd-0.3/libexec/iwd
shrinking /nix/store/jw5xx8dbi1113kzbqm3phkscxak4dkag-iwd-0.3/bin/iwmon
shrinking /nix/store/jw5xx8dbi1113kzbqm3phkscxak4dkag-iwd-0.3/bin/iwctl
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jw5xx8dbi1113kzbqm3phkscxak4dkag-iwd-0.3/libexec  /nix/store/jw5xx8dbi1113kzbqm3phkscxak4dkag-iwd-0.3/bin
patching script interpreter paths in /nix/store/jw5xx8dbi1113kzbqm3phkscxak4dkag-iwd-0.3
checking for references to /build in /nix/store/jw5xx8dbi1113kzbqm3phkscxak4dkag-iwd-0.3...
/nix/store/jw5xx8dbi1113kzbqm3phkscxak4dkag-iwd-0.3
```
