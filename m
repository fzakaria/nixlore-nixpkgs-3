From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profanity: fix build on darwin
Date: Fri, 16 Mar 2018 20:35:22 +0000
Message-ID: <36992.c373837471@nixpkgs.nixlore.dev>
In-Reply-To: <36992@nixpkgs.nixlore.dev>
References: <36992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36992#issuecomment-373837471
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36992&attempt_id=de94fe9d-7e9c-4c14-9e84-3183a5288c8a)

Attempted: stabber, profanity

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/w4y6qp6racxhgyf6ca6fgiawayk72nyl-profanity-0.5.1
shrinking /nix/store/w4y6qp6racxhgyf6ca6fgiawayk72nyl-profanity-0.5.1/bin/profanity
shrinking /nix/store/w4y6qp6racxhgyf6ca6fgiawayk72nyl-profanity-0.5.1/lib/libprofanity.so
gzipping man pages under /nix/store/w4y6qp6racxhgyf6ca6fgiawayk72nyl-profanity-0.5.1/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/w4y6qp6racxhgyf6ca6fgiawayk72nyl-profanity-0.5.1/lib  /nix/store/w4y6qp6racxhgyf6ca6fgiawayk72nyl-profanity-0.5.1/bin
patching script interpreter paths in /nix/store/w4y6qp6racxhgyf6ca6fgiawayk72nyl-profanity-0.5.1
checking for references to /build in /nix/store/w4y6qp6racxhgyf6ca6fgiawayk72nyl-profanity-0.5.1...
/nix/store/nwpqz1jnjcxhwh9pb7scym9w0zgdy652-stabber-ed75087e4483233eb2cc5472dbd85ddfb7a1d4d4
/nix/store/w4y6qp6racxhgyf6ca6fgiawayk72nyl-profanity-0.5.1
```
