From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: 7.0 -> 7.1
Date: Sun, 28 Oct 2018 10:52:28 +0000
Message-ID: <49232.c433694410@nixpkgs.nixlore.dev>
In-Reply-To: <49232@nixpkgs.nixlore.dev>
References: <49232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49232#issuecomment-433694410
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49232&attempt_id=e8578d8d-8523-4888-80c9-cdce9b92eb95)

Attempted: racket-minimal

Partial log (click to expand)
```
shrinking /nix/store/mx9bfrgh0dyi3ryx6b6kjsqasd1qzic0-racket-minimal-7.1/lib/racket/starter
shrinking /nix/store/mx9bfrgh0dyi3ryx6b6kjsqasd1qzic0-racket-minimal-7.1/bin/.racket-wrapped
gzipping man pages under /nix/store/mx9bfrgh0dyi3ryx6b6kjsqasd1qzic0-racket-minimal-7.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mx9bfrgh0dyi3ryx6b6kjsqasd1qzic0-racket-minimal-7.1/lib  /nix/store/mx9bfrgh0dyi3ryx6b6kjsqasd1qzic0-racket-minimal-7.1/bin
patching script interpreter paths in /nix/store/mx9bfrgh0dyi3ryx6b6kjsqasd1qzic0-racket-minimal-7.1
/nix/store/mx9bfrgh0dyi3ryx6b6kjsqasd1qzic0-racket-minimal-7.1/bin/.raco-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/mx9bfrgh0dyi3ryx6b6kjsqasd1qzic0-racket-minimal-7.1...
wrong ELF type
/nix/store/mx9bfrgh0dyi3ryx6b6kjsqasd1qzic0-racket-minimal-7.1
```
