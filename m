From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isocodes: 3.74 -> 3.79
Date: Fri, 30 Mar 2018 00:51:40 +0000
Message-ID: <38090.c377414782@nixpkgs.nixlore.dev>
In-Reply-To: <38090@nixpkgs.nixlore.dev>
References: <38090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38090#issuecomment-377414782
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38090&attempt_id=b81cb1b8-7d40-40d6-acd5-1d5cdd591f8e)

Attempted: isocodes

Partial log (click to expand)
```
 /nix/store/0svz5all13h1lxkfbx5y9vvy6r4cy422-coreutils-8.29/bin/mkdir -p '/nix/store/dmg7s7qvlzsphjlidcx2cgp2znwg71qr-iso-codes-3.79/share/pkgconfig'
 /nix/store/0svz5all13h1lxkfbx5y9vvy6r4cy422-coreutils-8.29/bin/install -c -m 644 iso-codes.pc '/nix/store/dmg7s7qvlzsphjlidcx2cgp2znwg71qr-iso-codes-3.79/share/pkgconfig'
make[2]: Leaving directory '/build/iso-codes-3.79'
make[1]: Leaving directory '/build/iso-codes-3.79'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dmg7s7qvlzsphjlidcx2cgp2znwg71qr-iso-codes-3.79
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/dmg7s7qvlzsphjlidcx2cgp2znwg71qr-iso-codes-3.79
checking for references to /build in /nix/store/dmg7s7qvlzsphjlidcx2cgp2znwg71qr-iso-codes-3.79...
/nix/store/dmg7s7qvlzsphjlidcx2cgp2znwg71qr-iso-codes-3.79
```
