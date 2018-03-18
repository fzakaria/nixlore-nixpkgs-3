From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.03] firefox updates (59.0 -> 59.0.1, firefox-esr: 52.7.1esr -> 52.7.2esr)
Date: Sun, 18 Mar 2018 18:13:01 +0000
Message-ID: <37309.c374026130@nixpkgs.nixlore.dev>
In-Reply-To: <37309@nixpkgs.nixlore.dev>
References: <37309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37309#issuecomment-374026130
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37309&attempt_id=f3845b8c-7f72-479e-8bba-4753544bbc7b)

Attempted: nss

Partial log (click to expand)
```
    86 1e 71 67
moduleSpec configdir='' certPrefix='' keyPrefix='' secmod='' flags=noCertDB, noModDB
Generate a DSA key pair ...
Moving /nix/store/ic0a78ykcwcj01q304mlakzv7zdm0vs2-nss-3.35/bin to /nix/store/hxlx6pn08l1f0kac244q7z2s2vkiv06r-nss-3.35-tools/bin
rmdir: failed to remove '/nix/store/ic0a78ykcwcj01q304mlakzv7zdm0vs2-nss-3.35': Directory not empty
Moving /nix/store/hxlx6pn08l1f0kac244q7z2s2vkiv06r-nss-3.35-tools/bin/nss-config to /nix/store/q9lzk1wb2rrn6s8nwkdg9whrwb3rkj3j-nss-3.35-dev/bin/nss-config
rmdir: failed to remove '/nix/store/hxlx6pn08l1f0kac244q7z2s2vkiv06r-nss-3.35-tools/bin': Directory not empty
Moving /nix/store/ic0a78ykcwcj01q304mlakzv7zdm0vs2-nss-3.35/lib/libcrmf.a to /nix/store/q9lzk1wb2rrn6s8nwkdg9whrwb3rkj3j-nss-3.35-dev/lib/libcrmf.a
rmdir: failed to remove '/nix/store/ic0a78ykcwcj01q304mlakzv7zdm0vs2-nss-3.35/lib': Directory not empty
/nix/store/ic0a78ykcwcj01q304mlakzv7zdm0vs2-nss-3.35
```
