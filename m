From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmesode: 0.9.1 -> 0.9.2
Date: Fri, 12 Oct 2018 20:51:08 +0000
Message-ID: <47767.c429458460@nixpkgs.nixlore.dev>
In-Reply-To: <47767@nixpkgs.nixlore.dev>
References: <47767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47767#issuecomment-429458460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47767&attempt_id=c2233e70-bfea-4fbd-8e3a-817489ff430e)

Attempted: profanity

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zbnpxwq9kh5a6dkbmhyh6mzj9ybf43aa-profanity-0.5.1
shrinking /nix/store/zbnpxwq9kh5a6dkbmhyh6mzj9ybf43aa-profanity-0.5.1/bin/profanity
shrinking /nix/store/zbnpxwq9kh5a6dkbmhyh6mzj9ybf43aa-profanity-0.5.1/lib/libprofanity.so
gzipping man pages under /nix/store/zbnpxwq9kh5a6dkbmhyh6mzj9ybf43aa-profanity-0.5.1/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zbnpxwq9kh5a6dkbmhyh6mzj9ybf43aa-profanity-0.5.1/lib  /nix/store/zbnpxwq9kh5a6dkbmhyh6mzj9ybf43aa-profanity-0.5.1/bin
patching script interpreter paths in /nix/store/zbnpxwq9kh5a6dkbmhyh6mzj9ybf43aa-profanity-0.5.1
checking for references to /build in /nix/store/zbnpxwq9kh5a6dkbmhyh6mzj9ybf43aa-profanity-0.5.1...
/nix/store/zbnpxwq9kh5a6dkbmhyh6mzj9ybf43aa-profanity-0.5.1
```
