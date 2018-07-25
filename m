From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: init 1.7.0
Date: Wed, 25 Jul 2018 22:38:37 +0000
Message-ID: <44111.c407918770@nixpkgs.nixlore.dev>
In-Reply-To: <44111@nixpkgs.nixlore.dev>
References: <44111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44111#issuecomment-407918770
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44111&attempt_id=316b9a97-ef03-4746-b5a7-fbd123dbc6ef)

Attempted: elixir

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/frndlk8gskkxd9a187p7gxx8ymrvl2c6-elixir-1.6.5
gzipping man pages under /nix/store/frndlk8gskkxd9a187p7gxx8ymrvl2c6-elixir-1.6.5/share/man/
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/frndlk8gskkxd9a187p7gxx8ymrvl2c6-elixir-1.6.5/lib  /nix/store/frndlk8gskkxd9a187p7gxx8ymrvl2c6-elixir-1.6.5/bin
patching script interpreter paths in /nix/store/frndlk8gskkxd9a187p7gxx8ymrvl2c6-elixir-1.6.5
/nix/store/frndlk8gskkxd9a187p7gxx8ymrvl2c6-elixir-1.6.5/lib/elixir/bin/iex: interpreter directive changed from "/bin/sh" to "/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/sh"
/nix/store/frndlk8gskkxd9a187p7gxx8ymrvl2c6-elixir-1.6.5/lib/elixir/bin/elixirc: interpreter directive changed from "/bin/sh" to "/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/sh"
/nix/store/frndlk8gskkxd9a187p7gxx8ymrvl2c6-elixir-1.6.5/lib/elixir/bin/elixir: interpreter directive changed from "/bin/sh" to "/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/frndlk8gskkxd9a187p7gxx8ymrvl2c6-elixir-1.6.5...
/nix/store/frndlk8gskkxd9a187p7gxx8ymrvl2c6-elixir-1.6.5
```
