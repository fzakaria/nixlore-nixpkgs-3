From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eolie: 0.9.37 -> 0.9.41
Date: Sat, 06 Oct 2018 00:23:19 +0000
Message-ID: <47942.c427530909@nixpkgs.nixlore.dev>
In-Reply-To: <47942@nixpkgs.nixlore.dev>
References: <47942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47942#issuecomment-427530909
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47942&attempt_id=8046dfa6-2699-4ca1-9cc2-7cde4987a9e3)

Attempted: eolie

Partial log (click to expand)
```
Wrapping program /nix/store/6xzw5ljnbyyay5m9gnrcv4wwlmc0hj1h-eolie-0.9.41/bin/eolie
Wrapping program /nix/store/6xzw5ljnbyyay5m9gnrcv4wwlmc0hj1h-eolie-0.9.41/libexec/eolie-sp
shrinking RPATHs of ELF executables and libraries in /nix/store/6xzw5ljnbyyay5m9gnrcv4wwlmc0hj1h-eolie-0.9.41
shrinking /nix/store/6xzw5ljnbyyay5m9gnrcv4wwlmc0hj1h-eolie-0.9.41/lib/eolie/webkitextension/libpythonloader.so
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6xzw5ljnbyyay5m9gnrcv4wwlmc0hj1h-eolie-0.9.41/lib  /nix/store/6xzw5ljnbyyay5m9gnrcv4wwlmc0hj1h-eolie-0.9.41/libexec  /nix/store/6xzw5ljnbyyay5m9gnrcv4wwlmc0hj1h-eolie-0.9.41/bin
patching script interpreter paths in /nix/store/6xzw5ljnbyyay5m9gnrcv4wwlmc0hj1h-eolie-0.9.41
checking for references to /build in /nix/store/6xzw5ljnbyyay5m9gnrcv4wwlmc0hj1h-eolie-0.9.41...
wrapping `/nix/store/6xzw5ljnbyyay5m9gnrcv4wwlmc0hj1h-eolie-0.9.41/bin/.eolie-wrapped'...
/nix/store/6xzw5ljnbyyay5m9gnrcv4wwlmc0hj1h-eolie-0.9.41
```
