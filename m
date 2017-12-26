From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Elixir: init 1.6-rc.0
Date: Tue, 26 Dec 2017 02:47:48 +0000
Message-ID: <33034.r85503824@nixpkgs.nixlore.dev>
In-Reply-To: <33034@nixpkgs.nixlore.dev>
References: <33034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33034#pullrequestreview-85503824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2cinpc4fhj68hnmhma33wivprbgp1h10-elixir-1.6.0-rc.0
gzipping man pages under /nix/store/2cinpc4fhj68hnmhma33wivprbgp1h10-elixir-1.6.0-rc.0/share/man/
stripping (with flags -S) in /nix/store/2cinpc4fhj68hnmhma33wivprbgp1h10-elixir-1.6.0-rc.0/lib  /nix/store/2cinpc4fhj68hnmhma33wivprbgp1h10-elixir-1.6.0-rc.0/bin 
patching script interpreter paths in /nix/store/2cinpc4fhj68hnmhma33wivprbgp1h10-elixir-1.6.0-rc.0
/nix/store/2cinpc4fhj68hnmhma33wivprbgp1h10-elixir-1.6.0-rc.0/lib/elixir/bin/elixir: interpreter directive changed from "/bin/sh" to "/nix/store/65l6hr8snf4v823f974k97jc65i7bhvf-bash-4.4-p12/bin/sh"
/nix/store/2cinpc4fhj68hnmhma33wivprbgp1h10-elixir-1.6.0-rc.0/lib/elixir/bin/iex: interpreter directive changed from "/bin/sh" to "/nix/store/65l6hr8snf4v823f974k97jc65i7bhvf-bash-4.4-p12/bin/sh"
/nix/store/2cinpc4fhj68hnmhma33wivprbgp1h10-elixir-1.6.0-rc.0/lib/elixir/bin/elixirc: interpreter directive changed from "/bin/sh" to "/nix/store/65l6hr8snf4v823f974k97jc65i7bhvf-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-elixir-1.6.0-rc.0.drv-0 in /nix/store/2cinpc4fhj68hnmhma33wivprbgp1h10-elixir-1.6.0-rc.0...
/nix/store/2cinpc4fhj68hnmhma33wivprbgp1h10-elixir-1.6.0-rc.0
```
