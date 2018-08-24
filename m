From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak-builder: 0.99.3 -> 1.0.0
Date: Fri, 24 Aug 2018 18:51:33 +0000
Message-ID: <45593.c415849944@nixpkgs.nixlore.dev>
In-Reply-To: <45593@nixpkgs.nixlore.dev>
References: <45593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45593#issuecomment-415849944
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45593&attempt_id=d10b12db-517b-4c58-a9fd-53c90d340018)

Attempted: flatpak-builder

Partial log (click to expand)
```
  CC       src/systemd/src/libsystemd-network/libsystemd_nm_la-sd-lldp.lo
  CC       src/systemd/src/libsystemd/sd-event/libsystemd_nm_la-sd-event.lo
  CC       src/systemd/src/libsystemd/sd-id128/libsystemd_nm_la-id128-util.lo
  CC       src/systemd/src/libsystemd/sd-id128/libsystemd_nm_la-sd-id128.lo
building of '/nix/store/4qhk25i23h57zpgavc00mclmkpf9p9af-network-manager-1.12.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/471ibsdjbb4frx66ifzlmspir5xrpnh6-libproxy-0.4.15.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7k7m0bqf1l44si8d2dpj1sfmm4p7n91y-glib-networking-2.56.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/04jk7p6xjckmpr9y3bb33yj72rf6q6y8-flatpak-0.99.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/98h5xdyfdx3cyrs0kxzxp946s005jx3a-flatpak-builder-1.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/98h5xdyfdx3cyrs0kxzxp946s005jx3a-flatpak-builder-1.0.0.drv' failed
```
