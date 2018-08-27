From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir_1_7: 1.7.2 -> 1.7.3
Date: Mon, 27 Aug 2018 14:23:28 +0000
Message-ID: <45673.c416243743@nixpkgs.nixlore.dev>
In-Reply-To: <45673@nixpkgs.nixlore.dev>
References: <45673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45673#issuecomment-416243743
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45673&attempt_id=ff085e07-cc8f-43ab-9a82-32285e196576)

Attempted: elixir_1_7

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/v62xbckhxagxyq6ykjqmdw1q7zs3gsbk-elixir-1.7.3
gzipping man pages under /nix/store/v62xbckhxagxyq6ykjqmdw1q7zs3gsbk-elixir-1.7.3/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v62xbckhxagxyq6ykjqmdw1q7zs3gsbk-elixir-1.7.3/lib  /nix/store/v62xbckhxagxyq6ykjqmdw1q7zs3gsbk-elixir-1.7.3/bin
patching script interpreter paths in /nix/store/v62xbckhxagxyq6ykjqmdw1q7zs3gsbk-elixir-1.7.3
/nix/store/v62xbckhxagxyq6ykjqmdw1q7zs3gsbk-elixir-1.7.3/lib/elixir/bin/iex: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/v62xbckhxagxyq6ykjqmdw1q7zs3gsbk-elixir-1.7.3/lib/elixir/bin/elixirc: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/v62xbckhxagxyq6ykjqmdw1q7zs3gsbk-elixir-1.7.3/lib/elixir/bin/elixir: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/v62xbckhxagxyq6ykjqmdw1q7zs3gsbk-elixir-1.7.3...
/nix/store/v62xbckhxagxyq6ykjqmdw1q7zs3gsbk-elixir-1.7.3
```
