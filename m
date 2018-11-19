From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protozero: 1.6.3 -> 1.6.4
Date: Mon, 19 Nov 2018 09:43:55 +0000
Message-ID: <50650.c439831510@nixpkgs.nixlore.dev>
In-Reply-To: <50650@nixpkgs.nixlore.dev>
References: <50650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50650#issuecomment-439831510
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50650&attempt_id=74d9036b-c18b-47a1-8e7d-2c6bac3c5d7e)

Attempted: libosmium

Partial log (click to expand)
```
-- Installing: /nix/store/pyi0pc49h183ykl4xpnhqzzf0fh8g29m-libosmium-2.14.2/include/osmium/handler/chain.hpp
-- Installing: /nix/store/pyi0pc49h183ykl4xpnhqzzf0fh8g29m-libosmium-2.14.2/include/osmium/handler/dump.hpp
-- Installing: /nix/store/pyi0pc49h183ykl4xpnhqzzf0fh8g29m-libosmium-2.14.2/include/osmium/handler/node_locations_for_ways.hpp
-- Installing: /nix/store/pyi0pc49h183ykl4xpnhqzzf0fh8g29m-libosmium-2.14.2/include/osmium/handler/object_relations.hpp
-- Installing: /nix/store/pyi0pc49h183ykl4xpnhqzzf0fh8g29m-libosmium-2.14.2/include/osmium/handler/check_order.hpp
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pyi0pc49h183ykl4xpnhqzzf0fh8g29m-libosmium-2.14.2
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/pyi0pc49h183ykl4xpnhqzzf0fh8g29m-libosmium-2.14.2
checking for references to /build in /nix/store/pyi0pc49h183ykl4xpnhqzzf0fh8g29m-libosmium-2.14.2...
```
