From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isocodes: 3.74 -> 3.79
Date: Fri, 30 Mar 2018 02:27:33 +0000
Message-ID: <38090.c377427941@nixpkgs.nixlore.dev>
In-Reply-To: <38090@nixpkgs.nixlore.dev>
References: <38090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38090#issuecomment-377427941
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38090&attempt_id=21dae582-8b12-4d40-98ea-9695208df880)

Attempted: isocodes

Partial log (click to expand)
```
 /nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/mkdir -p '/nix/store/f4drbvyns7il9s8wz5zspcvl80dx50yq-iso-codes-3.79/share/iso-codes/json'
 /nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/install -c -m 644 ./data/schema-639-3.json ./data/iso_3166-3.json ./data/iso_639-5.json ./data/schema-3166-1.json ./data/schema-3166-3.json ./data/iso_4217.json ./data/schema-4217.json ./data/schema-639-5.json ./data/iso_639-2.json ./data/schema-639-2.json ./data/iso_3166-2.json ./data/iso_639-3.json ./data/schema-15924.json ./data/iso_15924.json ./data/schema-3166-2.json ./data/iso_3166-1.json '/nix/store/f4drbvyns7il9s8wz5zspcvl80dx50yq-iso-codes-3.79/share/iso-codes/json'
 /nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/mkdir -p '/nix/store/f4drbvyns7il9s8wz5zspcvl80dx50yq-iso-codes-3.79/share/pkgconfig'
 /nix/store/ix13lzspi4vdn4wyn91l8vjl2dsfn0wa-coreutils-8.29/bin/install -c -m 644 iso-codes.pc '/nix/store/f4drbvyns7il9s8wz5zspcvl80dx50yq-iso-codes-3.79/share/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-iso-codes-3.79.drv-0/iso-codes-3.79'
make[1]: Leaving directory '/private/tmp/nix-build-iso-codes-3.79.drv-0/iso-codes-3.79'
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/f4drbvyns7il9s8wz5zspcvl80dx50yq-iso-codes-3.79
/nix/store/f4drbvyns7il9s8wz5zspcvl80dx50yq-iso-codes-3.79
```
