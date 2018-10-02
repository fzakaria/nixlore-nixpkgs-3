From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] build GTK icon caches for some packages
Date: Tue, 02 Oct 2018 22:06:47 +0000
Message-ID: <47690.c426446655@nixpkgs.nixlore.dev>
In-Reply-To: <47690@nixpkgs.nixlore.dev>
References: <47690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47690#issuecomment-426446655
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47690&attempt_id=763eeb51-5fba-4270-b71b-ca93dfef74b9)

Attempted: maia-icon-theme, paper-icon-theme, enlightenment.efl, gnome3.gnome-themes-extra, mate.mate-icon-theme-faenza, mate.mate-themes

Partial log (click to expand)
```
/nix/store/68pygvajxf0mnyll92cbznx4z91035c8-efl-1.21.1/bin/eo_debug: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/68pygvajxf0mnyll92cbznx4z91035c8-efl-1.21.1/bin/eina-bench-cmp: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/hwvbbmqyshry7q5r6qb612i12z8pgva9-python-2.7.15/bin/python2"
/nix/store/68pygvajxf0mnyll92cbznx4z91035c8-efl-1.21.1/lib/evas/utils/evas_generic_pdf_loader.libreoffice: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/68pygvajxf0mnyll92cbznx4z91035c8-efl-1.21.1...
/nix/store/94sg1q1sybg9q5035fil4g83ry9477qz-maia-icon-theme-2018-02-24
/nix/store/xg4cy1d92i4a18g8avlvk4yqg0k49wgi-paper-icon-theme-2018-06-24
/nix/store/68pygvajxf0mnyll92cbznx4z91035c8-efl-1.21.1
/nix/store/539p3diwgsf5bmzzpqgfwlnpsg43hjzy-gnome-themes-extra-3.28
/nix/store/i60xil4bf5bfnfyqq25adzbp3myfm36d-mate-icon-theme-faenza-1.20.0
/nix/store/yx45v35k9awi90whhwz5x36ih51vribl-mate-themes-3.22.18
```
