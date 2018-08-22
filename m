From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir_1_6: 1.6.5 -> 1.6.6
Date: Wed, 22 Aug 2018 22:47:03 +0000
Message-ID: <45488.c415208451@nixpkgs.nixlore.dev>
In-Reply-To: <45488@nixpkgs.nixlore.dev>
References: <45488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45488#issuecomment-415208451
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45488&attempt_id=05736d0e-bda7-4e25-b8a2-dff67b33625f)

Attempted: elixir_1_6

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/h34hj614lmdz3jwl78hkgkcdyxj91niw-elixir-1.6.6
gzipping man pages under /nix/store/h34hj614lmdz3jwl78hkgkcdyxj91niw-elixir-1.6.6/share/man/
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/h34hj614lmdz3jwl78hkgkcdyxj91niw-elixir-1.6.6/lib  /nix/store/h34hj614lmdz3jwl78hkgkcdyxj91niw-elixir-1.6.6/bin
patching script interpreter paths in /nix/store/h34hj614lmdz3jwl78hkgkcdyxj91niw-elixir-1.6.6
/nix/store/h34hj614lmdz3jwl78hkgkcdyxj91niw-elixir-1.6.6/lib/elixir/bin/iex: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
/nix/store/h34hj614lmdz3jwl78hkgkcdyxj91niw-elixir-1.6.6/lib/elixir/bin/elixir: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
/nix/store/h34hj614lmdz3jwl78hkgkcdyxj91niw-elixir-1.6.6/lib/elixir/bin/elixirc: interpreter directive changed from "/bin/sh" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/h34hj614lmdz3jwl78hkgkcdyxj91niw-elixir-1.6.6...
/nix/store/h34hj614lmdz3jwl78hkgkcdyxj91niw-elixir-1.6.6
```
