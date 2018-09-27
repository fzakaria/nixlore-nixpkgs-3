From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: 1.6.5 -> 1.7.0
Date: Thu, 27 Sep 2018 17:22:21 +0000
Message-ID: <47431.c425174490@nixpkgs.nixlore.dev>
In-Reply-To: <47431@nixpkgs.nixlore.dev>
References: <47431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47431#issuecomment-425174490
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47431&attempt_id=32c2bc79-822f-4046-812b-1173ae064d75)

Attempted: traefik

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lafxxg388ssdk8p0s7bksvixbnmqwpjq-traefik-1.7.0-bin
shrinking /nix/store/lafxxg388ssdk8p0s7bksvixbnmqwpjq-traefik-1.7.0-bin/bin/traefik
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lafxxg388ssdk8p0s7bksvixbnmqwpjq-traefik-1.7.0-bin/bin
patching script interpreter paths in /nix/store/lafxxg388ssdk8p0s7bksvixbnmqwpjq-traefik-1.7.0-bin
checking for references to /build in /nix/store/lafxxg388ssdk8p0s7bksvixbnmqwpjq-traefik-1.7.0-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/lafxxg388ssdk8p0s7bksvixbnmqwpjq-traefik-1.7.0-bin
```
