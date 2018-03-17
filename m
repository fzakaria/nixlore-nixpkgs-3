From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: 1.6.2 -> 1.6.4
Date: Sat, 17 Mar 2018 01:20:09 +0000
Message-ID: <37204.c373883204@nixpkgs.nixlore.dev>
In-Reply-To: <37204@nixpkgs.nixlore.dev>
References: <37204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37204#issuecomment-373883204
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37204&attempt_id=9edf194e-6f75-4a39-9fbf-f0bbf6258096)

Attempted: elixir

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-elixir-1.6.4.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/56brclmfwxyxlrhdwpdyznyx8h3x2486-elixir-1.6.4/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/56brclmfwxyxlrhdwpdyznyx8h3x2486-elixir-1.6.4/lib  /nix/store/56brclmfwxyxlrhdwpdyznyx8h3x2486-elixir-1.6.4/bin
patching script interpreter paths in /nix/store/56brclmfwxyxlrhdwpdyznyx8h3x2486-elixir-1.6.4
/nix/store/56brclmfwxyxlrhdwpdyznyx8h3x2486-elixir-1.6.4/lib/elixir/bin/elixir: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/56brclmfwxyxlrhdwpdyznyx8h3x2486-elixir-1.6.4/lib/elixir/bin/elixirc: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/56brclmfwxyxlrhdwpdyznyx8h3x2486-elixir-1.6.4/lib/elixir/bin/iex: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/56brclmfwxyxlrhdwpdyznyx8h3x2486-elixir-1.6.4
```
