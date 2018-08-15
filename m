From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: fix CVE-2018-14567 & CVE-2018-14404
Date: Wed, 15 Aug 2018 22:04:36 +0000
Message-ID: <45086.c413353144@nixpkgs.nixlore.dev>
In-Reply-To: <45086@nixpkgs.nixlore.dev>
References: <45086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45086#issuecomment-413353144
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45086&attempt_id=535739f3-584b-425f-a1f2-3cfc3cba0f51)

Attempted: libxml2

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/p0g8sah8mwpxrrvficflkg7r130myhzq-libxml2-2.9.8-py/lib
patching script interpreter paths in /nix/store/p0g8sah8mwpxrrvficflkg7r130myhzq-libxml2-2.9.8-py
checking for references to /build in /nix/store/p0g8sah8mwpxrrvficflkg7r130myhzq-libxml2-2.9.8-py...
Moving /nix/store/20w9svy9h6i0riyhxiw607v7gb4y3zhc-libxml2-2.9.8-bin/bin/xml2-config to /nix/store/8dk3ckjcx4xjvs52wzpi6r0ym51v3pyy-libxml2-2.9.8-dev/bin/xml2-config
rmdir: failed to remove '/nix/store/20w9svy9h6i0riyhxiw607v7gb4y3zhc-libxml2-2.9.8-bin/bin': Directory not empty
Moving /nix/store/2nn12kbsjvh36lcpzxd2wg1sqxwy1mn9-libxml2-2.9.8/lib/xml2Conf.sh to /nix/store/8dk3ckjcx4xjvs52wzpi6r0ym51v3pyy-libxml2-2.9.8-dev/lib/xml2Conf.sh
rmdir: failed to remove '/nix/store/2nn12kbsjvh36lcpzxd2wg1sqxwy1mn9-libxml2-2.9.8/lib': Directory not empty
Moving /nix/store/pb2ds9k600x7p0n02gn20dcgg767pj94-libxml2-2.9.8-man/share/man/man1 to /nix/store/20w9svy9h6i0riyhxiw607v7gb4y3zhc-libxml2-2.9.8-bin/share/man/man1
rmdir: failed to remove '/nix/store/pb2ds9k600x7p0n02gn20dcgg767pj94-libxml2-2.9.8-man/share/man': Directory not empty
/nix/store/20w9svy9h6i0riyhxiw607v7gb4y3zhc-libxml2-2.9.8-bin
```
