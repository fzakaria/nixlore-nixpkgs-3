From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: 1.7.3 -> 1.7.4
Date: Thu, 25 Oct 2018 14:14:08 +0000
Message-ID: <49103.c433067817@nixpkgs.nixlore.dev>
In-Reply-To: <49103@nixpkgs.nixlore.dev>
References: <49103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49103#issuecomment-433067817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49103&attempt_id=fab1a241-04b8-4596-9c20-e2ad60a88267)

Attempted: elixir

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/fxml6ki3013hq3frchlyycb0m9xp81md-elixir-1.7.4
gzipping man pages under /nix/store/fxml6ki3013hq3frchlyycb0m9xp81md-elixir-1.7.4/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fxml6ki3013hq3frchlyycb0m9xp81md-elixir-1.7.4/lib  /nix/store/fxml6ki3013hq3frchlyycb0m9xp81md-elixir-1.7.4/bin
patching script interpreter paths in /nix/store/fxml6ki3013hq3frchlyycb0m9xp81md-elixir-1.7.4
/nix/store/fxml6ki3013hq3frchlyycb0m9xp81md-elixir-1.7.4/lib/elixir/bin/iex: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/fxml6ki3013hq3frchlyycb0m9xp81md-elixir-1.7.4/lib/elixir/bin/elixirc: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/fxml6ki3013hq3frchlyycb0m9xp81md-elixir-1.7.4/lib/elixir/bin/elixir: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/fxml6ki3013hq3frchlyycb0m9xp81md-elixir-1.7.4...
/nix/store/fxml6ki3013hq3frchlyycb0m9xp81md-elixir-1.7.4
```
