From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Avoid using aliases, disallow aliases in release
Date: Thu, 19 Jul 2018 01:43:56 +0000
Message-ID: <43692.c406127657@nixpkgs.nixlore.dev>
In-Reply-To: <43692@nixpkgs.nixlore.dev>
References: <43692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43692#issuecomment-406127657
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43692&attempt_id=d37c33a3-9f35-4ceb-bebb-e91b26ad25bf)

Attempted: lollypop-portal, qtikz

Partial log (click to expand)
```
  CC       introspection/libnmdbus_la-org.freedesktop.NetworkManager.DnsManager.lo
  CC       introspection/libnmdbus_la-org.freedesktop.NetworkManager.IP4Config.lo
  CC       introspection/libnmdbus_la-org.freedesktop.NetworkManager.IP6Config.lo
building of '/nix/store/14vlkhsw2v216075qvzhs6yhkq9ahcnv-network-manager-1.12.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/y607bnarha492jmkxsxh0bc74ppcccpb-libproxy-0.4.15.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/73gz4nkifwpsjkh1wh1d7432nrkkyzxl-glib-networking-2.56.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2y6wc3knkhgqlxj6swmp1qmzv027qgc8-geoclue-2.4.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/315nfr3wrxwhvkwh7krkas9s20cikrlm-gnome-settings-daemon-3.28.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/18ihpphy7y6xs5zqxapfkx361vqglq21-lollypop-portal.drv': 1 dependencies couldn't be built
error: build of '/nix/store/18ihpphy7y6xs5zqxapfkx361vqglq21-lollypop-portal.drv', '/nix/store/7b482jg5dlmis6aycpjms3m4cvkf2v5j-qtikz-unstable-20161122.drv' failed
```
