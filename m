From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir: 1.7.0 -> 1.7.2
Date: Mon, 06 Aug 2018 17:01:21 +0000
Message-ID: <44534.c410777657@nixpkgs.nixlore.dev>
In-Reply-To: <44534@nixpkgs.nixlore.dev>
References: <44534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44534#issuecomment-410777657
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44534&attempt_id=c74d02f5-8a41-4610-acd5-0378e9cde227)

Attempted: beam.packages.erlang.elixir_1_7

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-elixir-1.7.2.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/ldbk6dmsg6z7qcxn8hni1vr34skbfjnq-elixir-1.7.2/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ldbk6dmsg6z7qcxn8hni1vr34skbfjnq-elixir-1.7.2/lib  /nix/store/ldbk6dmsg6z7qcxn8hni1vr34skbfjnq-elixir-1.7.2/bin
patching script interpreter paths in /nix/store/ldbk6dmsg6z7qcxn8hni1vr34skbfjnq-elixir-1.7.2
/nix/store/ldbk6dmsg6z7qcxn8hni1vr34skbfjnq-elixir-1.7.2/lib/elixir/bin/elixir: interpreter directive changed from "/bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
/nix/store/ldbk6dmsg6z7qcxn8hni1vr34skbfjnq-elixir-1.7.2/lib/elixir/bin/elixirc: interpreter directive changed from "/bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
/nix/store/ldbk6dmsg6z7qcxn8hni1vr34skbfjnq-elixir-1.7.2/lib/elixir/bin/iex: interpreter directive changed from "/bin/sh" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/sh"
/nix/store/ldbk6dmsg6z7qcxn8hni1vr34skbfjnq-elixir-1.7.2
```
