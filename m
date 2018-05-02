From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: 1.12.6 -> 1.12.8
Date: Wed, 02 May 2018 23:53:19 +0000
Message-ID: <39897.c386155903@nixpkgs.nixlore.dev>
In-Reply-To: <39897@nixpkgs.nixlore.dev>
References: <39897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39897#issuecomment-386155903
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39897&attempt_id=fece2df8-95d9-41f4-ac6c-0ab5751a1a7e)

Attempted: dbus

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/1x2jqbsksiix0iw0rz4wlnggz64ly9lp-dbus-1.12.8-lib/lib
patching script interpreter paths in /nix/store/1x2jqbsksiix0iw0rz4wlnggz64ly9lp-dbus-1.12.8-lib
checking for references to /build in /nix/store/1x2jqbsksiix0iw0rz4wlnggz64ly9lp-dbus-1.12.8-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/nipfi4d0365k8vk4f1awv94m8l897rh4-dbus-1.12.8-doc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/nipfi4d0365k8vk4f1awv94m8l897rh4-dbus-1.12.8-doc
checking for references to /build in /nix/store/nipfi4d0365k8vk4f1awv94m8l897rh4-dbus-1.12.8-doc...
Moving /nix/store/q2p724wzbngs5qrv96s2mny5bhsnm3jk-dbus-1.12.8/bin/dbus-launch to /nix/store/1x2jqbsksiix0iw0rz4wlnggz64ly9lp-dbus-1.12.8-lib/bin/dbus-launch
rmdir: failed to remove '/nix/store/q2p724wzbngs5qrv96s2mny5bhsnm3jk-dbus-1.12.8/bin': Directory not empty
/nix/store/q2p724wzbngs5qrv96s2mny5bhsnm3jk-dbus-1.12.8
```
