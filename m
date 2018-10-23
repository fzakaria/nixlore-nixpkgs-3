From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlformat: init at 0.8
Date: Tue, 23 Oct 2018 14:22:37 +0000
Message-ID: <48823.c432267654@nixpkgs.nixlore.dev>
In-Reply-To: <48823@nixpkgs.nixlore.dev>
References: <48823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48823#issuecomment-432267654
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48823&attempt_id=db5dab33-07fc-40e6-97db-11910ee7486d)

Attempted: ocamlformat

Partial log (click to expand)
```
moving /nix/store/fgs4fj0vvjm2iq55xd9krhil2hlxy1rk-ocamlformat-0.8/man to /nix/store/fgs4fj0vvjm2iq55xd9krhil2hlxy1rk-ocamlformat-0.8/share/man
moving /nix/store/fgs4fj0vvjm2iq55xd9krhil2hlxy1rk-ocamlformat-0.8/doc to /nix/store/fgs4fj0vvjm2iq55xd9krhil2hlxy1rk-ocamlformat-0.8/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/fgs4fj0vvjm2iq55xd9krhil2hlxy1rk-ocamlformat-0.8
shrinking /nix/store/fgs4fj0vvjm2iq55xd9krhil2hlxy1rk-ocamlformat-0.8/bin/ocamlformat
gzipping man pages under /nix/store/fgs4fj0vvjm2iq55xd9krhil2hlxy1rk-ocamlformat-0.8/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fgs4fj0vvjm2iq55xd9krhil2hlxy1rk-ocamlformat-0.8/lib  /nix/store/fgs4fj0vvjm2iq55xd9krhil2hlxy1rk-ocamlformat-0.8/bin
patching script interpreter paths in /nix/store/fgs4fj0vvjm2iq55xd9krhil2hlxy1rk-ocamlformat-0.8
checking for references to /build in /nix/store/fgs4fj0vvjm2iq55xd9krhil2hlxy1rk-ocamlformat-0.8...
/nix/store/fgs4fj0vvjm2iq55xd9krhil2hlxy1rk-ocamlformat-0.8
```
