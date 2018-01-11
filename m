From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update Elixir 1.6 RC
Date: Thu, 11 Jan 2018 16:10:32 +0000
Message-ID: <33751.r88214442@nixpkgs.nixlore.dev>
In-Reply-To: <33751@nixpkgs.nixlore.dev>
References: <33751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33751#pullrequestreview-88214442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: aarch64-linux

```
shrinking RPATHs of ELF executables and libraries in /nix/store/qcjpyan8jkq045hqizlfk9kq9kcd8bv1-elixir-1.6.0-rc.1
gzipping man pages under /nix/store/qcjpyan8jkq045hqizlfk9kq9kcd8bv1-elixir-1.6.0-rc.1/share/man/
strip is /nix/store/c6qj0j45xizkrx58i65j75a5ysmqhgrs-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qcjpyan8jkq045hqizlfk9kq9kcd8bv1-elixir-1.6.0-rc.1/lib  /nix/store/qcjpyan8jkq045hqizlfk9kq9kcd8bv1-elixir-1.6.0-rc.1/bin
patching script interpreter paths in /nix/store/qcjpyan8jkq045hqizlfk9kq9kcd8bv1-elixir-1.6.0-rc.1
/nix/store/qcjpyan8jkq045hqizlfk9kq9kcd8bv1-elixir-1.6.0-rc.1/lib/elixir/bin/elixir: interpreter directive changed from "/bin/sh" to "/nix/store/b2rfm1s05ria7d00r4p9r7f5lg7llazi-bash-4.4-p12/bin/sh"
/nix/store/qcjpyan8jkq045hqizlfk9kq9kcd8bv1-elixir-1.6.0-rc.1/lib/elixir/bin/elixirc: interpreter directive changed from "/bin/sh" to "/nix/store/b2rfm1s05ria7d00r4p9r7f5lg7llazi-bash-4.4-p12/bin/sh"
/nix/store/qcjpyan8jkq045hqizlfk9kq9kcd8bv1-elixir-1.6.0-rc.1/lib/elixir/bin/iex: interpreter directive changed from "/bin/sh" to "/nix/store/b2rfm1s05ria7d00r4p9r7f5lg7llazi-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/qcjpyan8jkq045hqizlfk9kq9kcd8bv1-elixir-1.6.0-rc.1...
/nix/store/qcjpyan8jkq045hqizlfk9kq9kcd8bv1-elixir-1.6.0-rc.1
```
