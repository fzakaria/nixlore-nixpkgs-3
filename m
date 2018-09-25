From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modern RabbitMQ
Date: Tue, 25 Sep 2018 09:42:09 +0000
Message-ID: <34265.c424275467@nixpkgs.nixlore.dev>
In-Reply-To: <34265@nixpkgs.nixlore.dev>
References: <34265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34265#issuecomment-424275467
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34265&attempt_id=e31623b8-123a-44a8-a7aa-e9844761de8a)

Attempted: rabbitmq-server

Partial log (click to expand)
```
gzipping man pages under /nix/store/9gbvnjvrbqdrzd5vgrvaqj46wi694lmb-elixir-1.6.6/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9gbvnjvrbqdrzd5vgrvaqj46wi694lmb-elixir-1.6.6/lib  /nix/store/9gbvnjvrbqdrzd5vgrvaqj46wi694lmb-elixir-1.6.6/bin
patching script interpreter paths in /nix/store/9gbvnjvrbqdrzd5vgrvaqj46wi694lmb-elixir-1.6.6
/nix/store/9gbvnjvrbqdrzd5vgrvaqj46wi694lmb-elixir-1.6.6/lib/elixir/bin/iex: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/9gbvnjvrbqdrzd5vgrvaqj46wi694lmb-elixir-1.6.6/lib/elixir/bin/elixirc: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/9gbvnjvrbqdrzd5vgrvaqj46wi694lmb-elixir-1.6.6/lib/elixir/bin/elixir: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/9gbvnjvrbqdrzd5vgrvaqj46wi694lmb-elixir-1.6.6...
cannot build derivation '/nix/store/1kgsv2m4k4zkfsbpab20kbjvaly7bjca-rabbitmq-server-3.7.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1kgsv2m4k4zkfsbpab20kbjvaly7bjca-rabbitmq-server-3.7.8.drv' failed
```
