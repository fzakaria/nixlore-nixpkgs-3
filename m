From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] libxml2: fix CVE-2018-14567 & CVE-2018-14404 & CVE-2018-9251
Date: Wed, 15 Aug 2018 21:26:13 +0000
Message-ID: <45087.c413342689@nixpkgs.nixlore.dev>
In-Reply-To: <45087@nixpkgs.nixlore.dev>
References: <45087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45087#issuecomment-413342689
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45087&attempt_id=1f326708-ec02-4a25-8fed-8adb7cf3c592)

Attempted: libxml2

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/4wvxwfkhp1nrvq8jhl5pdd49xzvmwlna-libxml2-2.9.7-py/lib
patching script interpreter paths in /nix/store/4wvxwfkhp1nrvq8jhl5pdd49xzvmwlna-libxml2-2.9.7-py
checking for references to /build in /nix/store/4wvxwfkhp1nrvq8jhl5pdd49xzvmwlna-libxml2-2.9.7-py...
Moving /nix/store/njmdbayzviqglax2hlxhfnfdr065ggi2-libxml2-2.9.7-bin/bin/xml2-config to /nix/store/yl5pnzjh8naajr7z99jq75msnmg26b3g-libxml2-2.9.7-dev/bin/xml2-config
rmdir: failed to remove '/nix/store/njmdbayzviqglax2hlxhfnfdr065ggi2-libxml2-2.9.7-bin/bin': Directory not empty
Moving /nix/store/k1zlikjjd5cbgdrx04fighq03lb0jha8-libxml2-2.9.7/lib/xml2Conf.sh to /nix/store/yl5pnzjh8naajr7z99jq75msnmg26b3g-libxml2-2.9.7-dev/lib/xml2Conf.sh
rmdir: failed to remove '/nix/store/k1zlikjjd5cbgdrx04fighq03lb0jha8-libxml2-2.9.7/lib': Directory not empty
Moving /nix/store/iyacj90j8akwnxbrxv9yil1ryw9am3ba-libxml2-2.9.7-man/share/man/man1 to /nix/store/njmdbayzviqglax2hlxhfnfdr065ggi2-libxml2-2.9.7-bin/share/man/man1
rmdir: failed to remove '/nix/store/iyacj90j8akwnxbrxv9yil1ryw9am3ba-libxml2-2.9.7-man/share/man': Directory not empty
/nix/store/njmdbayzviqglax2hlxhfnfdr065ggi2-libxml2-2.9.7-bin
```
