From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.evdi: 1.5.0 -> 1.5.0.2
Date: Fri, 07 Sep 2018 05:31:09 +0000
Message-ID: <46280.c419327518@nixpkgs.nixlore.dev>
In-Reply-To: <46280@nixpkgs.nixlore.dev>
References: <46280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46280#issuecomment-419327518
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46280&attempt_id=13bac80c-b8f7-4576-a573-d3e7d285d6cc)

Attempted: linuxPackages.evdi

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/1mx4b7wlirb5iz1wnjs2a3wx5ffgahmx-evdi-1.5.0.2
shrinking /nix/store/1mx4b7wlirb5iz1wnjs2a3wx5ffgahmx-evdi-1.5.0.2/lib/libevdi.so
shrinking /nix/store/1mx4b7wlirb5iz1wnjs2a3wx5ffgahmx-evdi-1.5.0.2/lib/modules/4.14.68/kernel/drivers/gpu/drm/evdi/evdi.ko
wrong ELF type
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1mx4b7wlirb5iz1wnjs2a3wx5ffgahmx-evdi-1.5.0.2/lib
patching script interpreter paths in /nix/store/1mx4b7wlirb5iz1wnjs2a3wx5ffgahmx-evdi-1.5.0.2
checking for references to /build in /nix/store/1mx4b7wlirb5iz1wnjs2a3wx5ffgahmx-evdi-1.5.0.2...
wrong ELF type
/nix/store/1mx4b7wlirb5iz1wnjs2a3wx5ffgahmx-evdi-1.5.0.2
```
