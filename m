From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: init 1.7.0
Date: Wed, 25 Jul 2018 22:36:33 +0000
Message-ID: <44111.c407918397@nixpkgs.nixlore.dev>
In-Reply-To: <44111@nixpkgs.nixlore.dev>
References: <44111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44111#issuecomment-407918397
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44111&attempt_id=b98cb4b2-a729-4465-827f-c6322200b7ff)

Attempted: elixir

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-elixir-1.6.5.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/4b52a3338byshnfvnv1f0vik3yfnj2bs-elixir-1.6.5/share/man/
strip is /nix/store/sixx1lfy97125f6hxymbwn64cb8z62p3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4b52a3338byshnfvnv1f0vik3yfnj2bs-elixir-1.6.5/lib  /nix/store/4b52a3338byshnfvnv1f0vik3yfnj2bs-elixir-1.6.5/bin
patching script interpreter paths in /nix/store/4b52a3338byshnfvnv1f0vik3yfnj2bs-elixir-1.6.5
/nix/store/4b52a3338byshnfvnv1f0vik3yfnj2bs-elixir-1.6.5/lib/elixir/bin/elixir: interpreter directive changed from "/bin/sh" to "/nix/store/ryb1pmpqm7xiznq5574lifykqrr30hg6-bash-4.4-p23/bin/sh"
/nix/store/4b52a3338byshnfvnv1f0vik3yfnj2bs-elixir-1.6.5/lib/elixir/bin/elixirc: interpreter directive changed from "/bin/sh" to "/nix/store/ryb1pmpqm7xiznq5574lifykqrr30hg6-bash-4.4-p23/bin/sh"
/nix/store/4b52a3338byshnfvnv1f0vik3yfnj2bs-elixir-1.6.5/lib/elixir/bin/iex: interpreter directive changed from "/bin/sh" to "/nix/store/ryb1pmpqm7xiznq5574lifykqrr30hg6-bash-4.4-p23/bin/sh"
/nix/store/4b52a3338byshnfvnv1f0vik3yfnj2bs-elixir-1.6.5
```
