From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: 1.10.24 -> 1.12.6
Date: Sun, 08 Apr 2018 00:54:54 +0000
Message-ID: <38581.c379510186@nixpkgs.nixlore.dev>
In-Reply-To: <38581@nixpkgs.nixlore.dev>
References: <38581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38581#issuecomment-379510186
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38581&attempt_id=68401683-25df-471b-bcda-fb62915b84d1)

Attempted: dbus

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/wdzazj38x653575ysdqp7gcpiwclvsrn-dbus-1.12.6-lib/lib
patching script interpreter paths in /nix/store/wdzazj38x653575ysdqp7gcpiwclvsrn-dbus-1.12.6-lib
checking for references to /build in /nix/store/wdzazj38x653575ysdqp7gcpiwclvsrn-dbus-1.12.6-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/dpxpkxbq5rfszmy2pvzglck21hafipm0-dbus-1.12.6-doc
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/dpxpkxbq5rfszmy2pvzglck21hafipm0-dbus-1.12.6-doc
checking for references to /build in /nix/store/dpxpkxbq5rfszmy2pvzglck21hafipm0-dbus-1.12.6-doc...
Moving /nix/store/fdqpsg72njvm5m7v39p7grr8xph5r81k-dbus-1.12.6/bin/dbus-launch to /nix/store/wdzazj38x653575ysdqp7gcpiwclvsrn-dbus-1.12.6-lib/bin/dbus-launch
rmdir: failed to remove '/nix/store/fdqpsg72njvm5m7v39p7grr8xph5r81k-dbus-1.12.6/bin': Directory not empty
/nix/store/fdqpsg72njvm5m7v39p7grr8xph5r81k-dbus-1.12.6
```
