From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-sharp-2_0: fix build
Date: Tue, 04 Sep 2018 20:55:41 +0000
Message-ID: <46060.c418514798@nixpkgs.nixlore.dev>
In-Reply-To: <46060@nixpkgs.nixlore.dev>
References: <46060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46060#issuecomment-418514798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46060&attempt_id=2672cda3-314b-4b0c-a2b5-3400c4dadf50)

Attempted: dbus-sharp-2_0

The following builds were skipped because they don't evaluate on aarch64-linux: tomboy

Partial log (click to expand)
```
 /nix/store/ck0x3a6c5g3764cdsrds5h4bgy0xmfyp-coreutils-8.29/bin/mkdir -p '/nix/store/n466f3ylk7bxkx0lsxy3nvd7n0wd0s6c-dbus-sharp-0.8.1/lib/pkgconfig'
 /nix/store/ck0x3a6c5g3764cdsrds5h4bgy0xmfyp-coreutils-8.29/bin/install -c -m 644 dbus-sharp-2.0.pc '/nix/store/n466f3ylk7bxkx0lsxy3nvd7n0wd0s6c-dbus-sharp-0.8.1/lib/pkgconfig'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n466f3ylk7bxkx0lsxy3nvd7n0wd0s6c-dbus-sharp-0.8.1
patching script interpreter paths in /nix/store/n466f3ylk7bxkx0lsxy3nvd7n0wd0s6c-dbus-sharp-0.8.1
checking for references to /build in /nix/store/n466f3ylk7bxkx0lsxy3nvd7n0wd0s6c-dbus-sharp-0.8.1...
/nix/store/n466f3ylk7bxkx0lsxy3nvd7n0wd0s6c-dbus-sharp-0.8.1
```
