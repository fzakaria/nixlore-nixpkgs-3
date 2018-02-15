From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8812au: 4.3.20 -> 5.2.20_25672.20171213
Date: Thu, 15 Feb 2018 08:23:52 +0000
Message-ID: <34995.c365855700@nixpkgs.nixlore.dev>
In-Reply-To: <34995@nixpkgs.nixlore.dev>
References: <34995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34995#issuecomment-365855700
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34995&attempt_id=c218fafb-925e-452b-814a-40c66e0c0f13)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f25d5shx59by765gz5qgk7xm942ims53-rtl8812au-4.9.81-5.2.20_25672.20171213
shrinking /nix/store/f25d5shx59by765gz5qgk7xm942ims53-rtl8812au-4.9.81-5.2.20_25672.20171213/lib/modules/4.9.81/kernel/net/wireless/8812au.ko
wrong ELF type
stripping (with flags -S) in /nix/store/f25d5shx59by765gz5qgk7xm942ims53-rtl8812au-4.9.81-5.2.20_25672.20171213/lib
patching script interpreter paths in /nix/store/f25d5shx59by765gz5qgk7xm942ims53-rtl8812au-4.9.81-5.2.20_25672.20171213
checking for references to /build in /nix/store/f25d5shx59by765gz5qgk7xm942ims53-rtl8812au-4.9.81-5.2.20_25672.20171213...
wrong ELF type
/nix/store/f25d5shx59by765gz5qgk7xm942ims53-rtl8812au-4.9.81-5.2.20_25672.20171213
/nix/store/sh1m03y1ap26x8qhdpngzrcyk4z19yqh-rtl8812au-4.15-5.2.20_25672.20171213
```
