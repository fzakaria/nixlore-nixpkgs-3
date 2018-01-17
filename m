From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Elixir: 1.6-rc -> 1.6
Date: Wed, 17 Jan 2018 19:26:05 +0000
Message-ID: <33986.r89561706@nixpkgs.nixlore.dev>
In-Reply-To: <33986@nixpkgs.nixlore.dev>
References: <33986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33986#pullrequestreview-89561706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
shrinking RPATHs of ELF executables and libraries in /nix/store/wa3dhvc3jdf93hw3f6j8icjisg83x9a4-elixir-1.6.0
gzipping man pages under /nix/store/wa3dhvc3jdf93hw3f6j8icjisg83x9a4-elixir-1.6.0/share/man/
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wa3dhvc3jdf93hw3f6j8icjisg83x9a4-elixir-1.6.0/lib  /nix/store/wa3dhvc3jdf93hw3f6j8icjisg83x9a4-elixir-1.6.0/bin 
patching script interpreter paths in /nix/store/wa3dhvc3jdf93hw3f6j8icjisg83x9a4-elixir-1.6.0
/nix/store/wa3dhvc3jdf93hw3f6j8icjisg83x9a4-elixir-1.6.0/lib/elixir/bin/elixir: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
/nix/store/wa3dhvc3jdf93hw3f6j8icjisg83x9a4-elixir-1.6.0/lib/elixir/bin/iex: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
/nix/store/wa3dhvc3jdf93hw3f6j8icjisg83x9a4-elixir-1.6.0/lib/elixir/bin/elixirc: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-elixir-1.6.0.drv-0 in /nix/store/wa3dhvc3jdf93hw3f6j8icjisg83x9a4-elixir-1.6.0...
/nix/store/wa3dhvc3jdf93hw3f6j8icjisg83x9a4-elixir-1.6.0
```
