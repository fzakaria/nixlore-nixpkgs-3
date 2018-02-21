From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket-minimal: build on darwin
Date: Wed, 21 Feb 2018 19:12:21 +0000
Message-ID: <35285.c367436976@nixpkgs.nixlore.dev>
In-Reply-To: <35285@nixpkgs.nixlore.dev>
References: <35285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35285#issuecomment-367436976
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35285&attempt_id=35e3089f-a84a-4415-9ab6-a1d27c2c3704)

Partial log (click to expand)
```
cp "../COPYING-libscheme.txt" "../COPYING_LESSER.txt" "../COPYING.txt" "/nix/store/20jh9mdzw4ngyg6h2205lfpwhcjwj0ca-racket-minimal-6.12/share/racket"/
make[2]: Leaving directory '/private/tmp/nix-build-racket-minimal-6.12.drv-0/racket-6.12/src/build'
make[1]: Leaving directory '/private/tmp/nix-build-racket-minimal-6.12.drv-0/racket-6.12/src/build'
post-installation fixup
gzipping man pages under /nix/store/20jh9mdzw4ngyg6h2205lfpwhcjwj0ca-racket-minimal-6.12/share/man/
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/20jh9mdzw4ngyg6h2205lfpwhcjwj0ca-racket-minimal-6.12/lib  /nix/store/20jh9mdzw4ngyg6h2205lfpwhcjwj0ca-racket-minimal-6.12/bin
patching script interpreter paths in /nix/store/20jh9mdzw4ngyg6h2205lfpwhcjwj0ca-racket-minimal-6.12
/nix/store/20jh9mdzw4ngyg6h2205lfpwhcjwj0ca-racket-minimal-6.12/bin/.raco-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/sh"
/nix/store/20jh9mdzw4ngyg6h2205lfpwhcjwj0ca-racket-minimal-6.12
```
