From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isocodes: 3.74 -> 3.79
Date: Fri, 30 Mar 2018 00:50:43 +0000
Message-ID: <38090.c377414649@nixpkgs.nixlore.dev>
In-Reply-To: <38090@nixpkgs.nixlore.dev>
References: <38090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38090#issuecomment-377414649
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38090&attempt_id=d0e1bd50-28a2-4e18-b5da-dc2edba6c87f)

Attempted: isocodes

Partial log (click to expand)
```
 /nix/store/jy9knxp7nmw80jkf932axrs1b4p9k4hi-coreutils-8.29/bin/install -c -m 644 ./data/schema-639-3.json ./data/iso_3166-3.json ./data/iso_4217.json ./data/iso_639-5.json ./data/schema-3166-1.json ./data/schema-3166-3.json ./data/iso_639-2.json ./data/schema-15924.json ./data/schema-4217.json ./data/schema-639-5.json ./data/schema-639-2.json ./data/iso_3166-2.json ./data/iso_639-3.json ./data/iso_15924.json ./data/schema-3166-2.json ./data/iso_3166-1.json '/nix/store/q1s7gn90d08dg7lifld8nhxzb6qxzl5y-iso-codes-3.79/share/iso-codes/json'
 /nix/store/jy9knxp7nmw80jkf932axrs1b4p9k4hi-coreutils-8.29/bin/mkdir -p '/nix/store/q1s7gn90d08dg7lifld8nhxzb6qxzl5y-iso-codes-3.79/share/pkgconfig'
 /nix/store/jy9knxp7nmw80jkf932axrs1b4p9k4hi-coreutils-8.29/bin/install -c -m 644 iso-codes.pc '/nix/store/q1s7gn90d08dg7lifld8nhxzb6qxzl5y-iso-codes-3.79/share/pkgconfig'
make[2]: Leaving directory '/build/iso-codes-3.79'
make[1]: Leaving directory '/build/iso-codes-3.79'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q1s7gn90d08dg7lifld8nhxzb6qxzl5y-iso-codes-3.79
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/q1s7gn90d08dg7lifld8nhxzb6qxzl5y-iso-codes-3.79
checking for references to /build in /nix/store/q1s7gn90d08dg7lifld8nhxzb6qxzl5y-iso-codes-3.79...
```
