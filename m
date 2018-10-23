From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlformat: init at 0.8
Date: Tue, 23 Oct 2018 14:22:21 +0000
Message-ID: <48823.c432267551@nixpkgs.nixlore.dev>
In-Reply-To: <48823@nixpkgs.nixlore.dev>
References: <48823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48823#issuecomment-432267551
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48823&attempt_id=1c3a69fb-f5bf-4e6a-9e43-f8d75ff6c3f6)

Attempted: ocamlformat

Partial log (click to expand)
```
moving /nix/store/bvjh80wspn8dqsrwyy94fzra2f16qvgb-ocamlformat-0.8/man to /nix/store/bvjh80wspn8dqsrwyy94fzra2f16qvgb-ocamlformat-0.8/share/man
moving /nix/store/bvjh80wspn8dqsrwyy94fzra2f16qvgb-ocamlformat-0.8/doc to /nix/store/bvjh80wspn8dqsrwyy94fzra2f16qvgb-ocamlformat-0.8/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/bvjh80wspn8dqsrwyy94fzra2f16qvgb-ocamlformat-0.8
shrinking /nix/store/bvjh80wspn8dqsrwyy94fzra2f16qvgb-ocamlformat-0.8/bin/ocamlformat
gzipping man pages under /nix/store/bvjh80wspn8dqsrwyy94fzra2f16qvgb-ocamlformat-0.8/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bvjh80wspn8dqsrwyy94fzra2f16qvgb-ocamlformat-0.8/lib  /nix/store/bvjh80wspn8dqsrwyy94fzra2f16qvgb-ocamlformat-0.8/bin
patching script interpreter paths in /nix/store/bvjh80wspn8dqsrwyy94fzra2f16qvgb-ocamlformat-0.8
checking for references to /build in /nix/store/bvjh80wspn8dqsrwyy94fzra2f16qvgb-ocamlformat-0.8...
/nix/store/bvjh80wspn8dqsrwyy94fzra2f16qvgb-ocamlformat-0.8
```
