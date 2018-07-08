From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-prompt: 0.11.1 -> 0.11.2
Date: Sun, 08 Jul 2018 07:56:08 +0000
Message-ID: <43194.c403270002@nixpkgs.nixlore.dev>
In-Reply-To: <43194@nixpkgs.nixlore.dev>
References: <43194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43194#issuecomment-403270002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43194&attempt_id=03b96414-51d1-4e20-8004-bb1e297a9f11)

Attempted: http-prompt

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1gzy7b5js44k972zrjzd5g2rjk00l901-http-prompt-0.11.2
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1gzy7b5js44k972zrjzd5g2rjk00l901-http-prompt-0.11.2/lib  /nix/store/1gzy7b5js44k972zrjzd5g2rjk00l901-http-prompt-0.11.2/bin
patching script interpreter paths in /nix/store/1gzy7b5js44k972zrjzd5g2rjk00l901-http-prompt-0.11.2
checking for references to /build in /nix/store/1gzy7b5js44k972zrjzd5g2rjk00l901-http-prompt-0.11.2...
wrapping `/nix/store/1gzy7b5js44k972zrjzd5g2rjk00l901-http-prompt-0.11.2/bin/http-prompt'...
running install tests
/nix/store/1gzy7b5js44k972zrjzd5g2rjk00l901-http-prompt-0.11.2
```
