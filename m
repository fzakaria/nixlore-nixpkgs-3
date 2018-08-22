From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir_1_6: 1.6.5 -> 1.6.6
Date: Wed, 22 Aug 2018 22:46:57 +0000
Message-ID: <45488.c415208423@nixpkgs.nixlore.dev>
In-Reply-To: <45488@nixpkgs.nixlore.dev>
References: <45488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45488#issuecomment-415208423
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45488&attempt_id=6342a481-40d0-4086-976e-abda2eacc82d)

Attempted: elixir_1_6

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-elixir-1.6.6.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/lavvpkf81cv6qrirysh0gzqw5ak5nhis-elixir-1.6.6/share/man/
/nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip is /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip
stripping (with command /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip and flags -S) in /nix/store/lavvpkf81cv6qrirysh0gzqw5ak5nhis-elixir-1.6.6/lib  /nix/store/lavvpkf81cv6qrirysh0gzqw5ak5nhis-elixir-1.6.6/bin
patching script interpreter paths in /nix/store/lavvpkf81cv6qrirysh0gzqw5ak5nhis-elixir-1.6.6
/nix/store/lavvpkf81cv6qrirysh0gzqw5ak5nhis-elixir-1.6.6/lib/elixir/bin/elixir: interpreter directive changed from "/bin/sh" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/sh"
/nix/store/lavvpkf81cv6qrirysh0gzqw5ak5nhis-elixir-1.6.6/lib/elixir/bin/elixirc: interpreter directive changed from "/bin/sh" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/sh"
/nix/store/lavvpkf81cv6qrirysh0gzqw5ak5nhis-elixir-1.6.6/lib/elixir/bin/iex: interpreter directive changed from "/bin/sh" to "/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/sh"
/nix/store/lavvpkf81cv6qrirysh0gzqw5ak5nhis-elixir-1.6.6
```
