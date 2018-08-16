From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtlyst: 1.1.0 -> 1.2.0
Date: Thu, 16 Aug 2018 17:54:07 +0000
Message-ID: <45121.c413631051@nixpkgs.nixlore.dev>
In-Reply-To: <45121@nixpkgs.nixlore.dev>
References: <45121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45121#issuecomment-413631051
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45121&attempt_id=c77de269-3e27-444a-a6b2-b4fde0cae228)

Attempted: virtlyst

Partial log (click to expand)
```
  libGrantlee_Templates.so.5 -> found: /nix/store/8fdmfdkhrv2whksmnma1v7phjahd51yj-grantlee-5.1.0/lib/libGrantlee_Templates.so.5
  libQt5Network.so.5 -> found: /nix/store/3nkbphxfk9ynvfxjkasgh6qk56ia7w5g-qtbase-5.11.1/lib/libQt5Network.so.5
  libQt5Sql.so.5 -> found: /nix/store/3nkbphxfk9ynvfxjkasgh6qk56ia7w5g-qtbase-5.11.1/lib/libQt5Sql.so.5
  libQt5Xml.so.5 -> found: /nix/store/3nkbphxfk9ynvfxjkasgh6qk56ia7w5g-qtbase-5.11.1/lib/libQt5Xml.so.5
  libvirt.so.0 -> found: /nix/store/afqnfrf9zkdzfc1pnr23nx6a8c6bdzyc-libvirt-4.6.0/lib/libvirt.so.0
  libQt5Core.so.5 -> found: /nix/store/3nkbphxfk9ynvfxjkasgh6qk56ia7w5g-qtbase-5.11.1/lib/libQt5Core.so.5
  libstdc++.so.6 -> found: /nix/store/ri3iwhv860fq7nkcyc8aqj586idj87p2-gcc-7.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/hriarxgys4p0qsrvfx23wnyzax45k3cs-cutelyst-2.5.1/lib:/nix/store/hriarxgys4p0qsrvfx23wnyzax45k3cs-cutelyst-2.5.1/lib:/nix/store/hriarxgys4p0qsrvfx23wnyzax45k3cs-cutelyst-2.5.1/lib:/nix/store/hriarxgys4p0qsrvfx23wnyzax45k3cs-cutelyst-2.5.1/lib:/nix/store/hriarxgys4p0qsrvfx23wnyzax45k3cs-cutelyst-2.5.1/lib:/nix/store/hriarxgys4p0qsrvfx23wnyzax45k3cs-cutelyst-2.5.1/lib:/nix/store/8fdmfdkhrv2whksmnma1v7phjahd51yj-grantlee-5.1.0/lib:/nix/store/3nkbphxfk9ynvfxjkasgh6qk56ia7w5g-qtbase-5.11.1/lib:/nix/store/3nkbphxfk9ynvfxjkasgh6qk56ia7w5g-qtbase-5.11.1/lib:/nix/store/3nkbphxfk9ynvfxjkasgh6qk56ia7w5g-qtbase-5.11.1/lib:/nix/store/afqnfrf9zkdzfc1pnr23nx6a8c6bdzyc-libvirt-4.6.0/lib:/nix/store/3nkbphxfk9ynvfxjkasgh6qk56ia7w5g-qtbase-5.11.1/lib:/nix/store/ri3iwhv860fq7nkcyc8aqj586idj87p2-gcc-7.3.0-lib/lib
postPatchMkspecs
/nix/store/0y8qsdv7vy3cqwl9hfwqqcr71n0adgh2-virtlyst-1.2.0
```
