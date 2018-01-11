From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update Elixir 1.6 RC
Date: Thu, 11 Jan 2018 16:09:18 +0000
Message-ID: <33751.r88213932@nixpkgs.nixlore.dev>
In-Reply-To: <33751@nixpkgs.nixlore.dev>
References: <33751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33751#pullrequestreview-88213932
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
shrinking RPATHs of ELF executables and libraries in /nix/store/kfsfi2lh1a5v6x7i7ywb2cb4bykralql-elixir-1.6.0-rc.1
gzipping man pages under /nix/store/kfsfi2lh1a5v6x7i7ywb2cb4bykralql-elixir-1.6.0-rc.1/share/man/
strip is /nix/store/wxn5gn8amxm1w0ikcx4gbs8a17wvss4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kfsfi2lh1a5v6x7i7ywb2cb4bykralql-elixir-1.6.0-rc.1/lib  /nix/store/kfsfi2lh1a5v6x7i7ywb2cb4bykralql-elixir-1.6.0-rc.1/bin 
patching script interpreter paths in /nix/store/kfsfi2lh1a5v6x7i7ywb2cb4bykralql-elixir-1.6.0-rc.1
/nix/store/kfsfi2lh1a5v6x7i7ywb2cb4bykralql-elixir-1.6.0-rc.1/lib/elixir/bin/elixirc: interpreter directive changed from "/bin/sh" to "/nix/store/nkq0n2m4shlbdvdq0qijib5zyzgmn0vq-bash-4.4-p12/bin/sh"
/nix/store/kfsfi2lh1a5v6x7i7ywb2cb4bykralql-elixir-1.6.0-rc.1/lib/elixir/bin/elixir: interpreter directive changed from "/bin/sh" to "/nix/store/nkq0n2m4shlbdvdq0qijib5zyzgmn0vq-bash-4.4-p12/bin/sh"
/nix/store/kfsfi2lh1a5v6x7i7ywb2cb4bykralql-elixir-1.6.0-rc.1/lib/elixir/bin/iex: interpreter directive changed from "/bin/sh" to "/nix/store/nkq0n2m4shlbdvdq0qijib5zyzgmn0vq-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-elixir-1.6.0-rc.1.drv-0 in /nix/store/kfsfi2lh1a5v6x7i7ywb2cb4bykralql-elixir-1.6.0-rc.1...
/nix/store/kfsfi2lh1a5v6x7i7ywb2cb4bykralql-elixir-1.6.0-rc.1
```
