From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.9.5 -> 2.9.7 (fixes CVE-2017-15412)
Date: Sun, 14 Jan 2018 00:24:02 +0000
Message-ID: <33845.r88670471@nixpkgs.nixlore.dev>
In-Reply-To: <33845@nixpkgs.nixlore.dev>
References: <33845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33845#pullrequestreview-88670471
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: aarch64-linux

```
stripping (with flags -S) in /nix/store/y6wdmg7zabbdp1cw7yjaxvk96fbp238i-libxml2-2.9.7-py/lib
patching script interpreter paths in /nix/store/y6wdmg7zabbdp1cw7yjaxvk96fbp238i-libxml2-2.9.7-py
checking for references to /build in /nix/store/y6wdmg7zabbdp1cw7yjaxvk96fbp238i-libxml2-2.9.7-py...
Moving /nix/store/sr0jh8f2rzza19wksxsl745306sc4h94-libxml2-2.9.7-bin/bin/xml2-config to /nix/store/zcdyd5sjf2fgc1rnyvxqmfrgj8kgvgzx-libxml2-2.9.7-dev/bin/xml2-config
rmdir: failed to remove '/nix/store/sr0jh8f2rzza19wksxsl745306sc4h94-libxml2-2.9.7-bin/bin': Directory not empty
Moving /nix/store/msbzxicycid9xag25sivysnwdh8vj9cx-libxml2-2.9.7/lib/xml2Conf.sh to /nix/store/zcdyd5sjf2fgc1rnyvxqmfrgj8kgvgzx-libxml2-2.9.7-dev/lib/xml2Conf.sh
rmdir: failed to remove '/nix/store/msbzxicycid9xag25sivysnwdh8vj9cx-libxml2-2.9.7/lib': Directory not empty
Moving /nix/store/flybrdamv9fr7y7la974x9zldhkv142a-libxml2-2.9.7-man/share/man/man1 to /nix/store/sr0jh8f2rzza19wksxsl745306sc4h94-libxml2-2.9.7-bin/share/man/man1
rmdir: failed to remove '/nix/store/flybrdamv9fr7y7la974x9zldhkv142a-libxml2-2.9.7-man/share/man': Directory not empty
/nix/store/sr0jh8f2rzza19wksxsl745306sc4h94-libxml2-2.9.7-bin
```
