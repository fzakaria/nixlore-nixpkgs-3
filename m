From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir_1_7: 1.7.2 -> 1.7.3
Date: Mon, 27 Aug 2018 14:06:25 +0000
Message-ID: <45673.c416238316@nixpkgs.nixlore.dev>
In-Reply-To: <45673@nixpkgs.nixlore.dev>
References: <45673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45673#issuecomment-416238316
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45673&attempt_id=9a1a3fc1-f08f-4504-8389-81b25a79a7fa)

Attempted: elixir_1_7

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-elixir-1.7.3.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/xnv7h3xdazkg32gljbv1sfrs4g3w8mar-elixir-1.7.3/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xnv7h3xdazkg32gljbv1sfrs4g3w8mar-elixir-1.7.3/lib  /nix/store/xnv7h3xdazkg32gljbv1sfrs4g3w8mar-elixir-1.7.3/bin
patching script interpreter paths in /nix/store/xnv7h3xdazkg32gljbv1sfrs4g3w8mar-elixir-1.7.3
/nix/store/xnv7h3xdazkg32gljbv1sfrs4g3w8mar-elixir-1.7.3/lib/elixir/bin/elixir: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/xnv7h3xdazkg32gljbv1sfrs4g3w8mar-elixir-1.7.3/lib/elixir/bin/elixirc: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/xnv7h3xdazkg32gljbv1sfrs4g3w8mar-elixir-1.7.3/lib/elixir/bin/iex: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/xnv7h3xdazkg32gljbv1sfrs4g3w8mar-elixir-1.7.3
```
