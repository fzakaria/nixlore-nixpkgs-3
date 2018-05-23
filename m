From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: 1.6.4 -> 1.6.5
Date: Wed, 23 May 2018 15:45:30 +0000
Message-ID: <40998.c391396600@nixpkgs.nixlore.dev>
In-Reply-To: <40998@nixpkgs.nixlore.dev>
References: <40998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40998#issuecomment-391396600
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40998&attempt_id=ea2275cb-332a-4045-976f-8f6a48f10381)

Attempted: elixir

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-elixir-1.6.5.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/0hrb19gpj1wc6wm7yw8plcqxrkb3s0yj-elixir-1.6.5/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0hrb19gpj1wc6wm7yw8plcqxrkb3s0yj-elixir-1.6.5/lib  /nix/store/0hrb19gpj1wc6wm7yw8plcqxrkb3s0yj-elixir-1.6.5/bin
patching script interpreter paths in /nix/store/0hrb19gpj1wc6wm7yw8plcqxrkb3s0yj-elixir-1.6.5
/nix/store/0hrb19gpj1wc6wm7yw8plcqxrkb3s0yj-elixir-1.6.5/lib/elixir/bin/elixir: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/0hrb19gpj1wc6wm7yw8plcqxrkb3s0yj-elixir-1.6.5/lib/elixir/bin/elixirc: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/0hrb19gpj1wc6wm7yw8plcqxrkb3s0yj-elixir-1.6.5/lib/elixir/bin/iex: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/0hrb19gpj1wc6wm7yw8plcqxrkb3s0yj-elixir-1.6.5
```
