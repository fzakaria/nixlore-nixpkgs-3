From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: 1.12.8 -> 1.12.10
Date: Thu, 09 Aug 2018 11:20:23 +0000
Message-ID: <44789.c411724425@nixpkgs.nixlore.dev>
In-Reply-To: <44789@nixpkgs.nixlore.dev>
References: <44789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44789#issuecomment-411724425
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44789&attempt_id=fad87101-56ea-4e24-9f05-47b431d28558)

Attempted: dbus

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/qsyyzadknafrx2i47ix1rvakz7bxbi8s-dbus-1.12.10-lib/lib
patching script interpreter paths in /nix/store/qsyyzadknafrx2i47ix1rvakz7bxbi8s-dbus-1.12.10-lib
checking for references to /build in /nix/store/qsyyzadknafrx2i47ix1rvakz7bxbi8s-dbus-1.12.10-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/kziy9bzpsc9q0fif4vin768363d141k3-dbus-1.12.10-doc
strip is /nix/store/4c1sp8g7p4vqi562jzj8wbcp84zxp03l-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/kziy9bzpsc9q0fif4vin768363d141k3-dbus-1.12.10-doc
checking for references to /build in /nix/store/kziy9bzpsc9q0fif4vin768363d141k3-dbus-1.12.10-doc...
Moving /nix/store/d2zxmm124dbcg3d3hj9qr7lgrwf2mhsa-dbus-1.12.10/bin/dbus-launch to /nix/store/qsyyzadknafrx2i47ix1rvakz7bxbi8s-dbus-1.12.10-lib/bin/dbus-launch
rmdir: failed to remove '/nix/store/d2zxmm124dbcg3d3hj9qr7lgrwf2mhsa-dbus-1.12.10/bin': Directory not empty
/nix/store/d2zxmm124dbcg3d3hj9qr7lgrwf2mhsa-dbus-1.12.10
```
