From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.9.5 -> 2.9.7 (fixes CVE-2017-15412)
Date: Sun, 14 Jan 2018 00:22:20 +0000
Message-ID: <33845.r88670446@nixpkgs.nixlore.dev>
In-Reply-To: <33845@nixpkgs.nixlore.dev>
References: <33845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33845#pullrequestreview-88670446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
stripping (with flags -S) in /nix/store/kin0y3b6ay1zqig42bb4rpqzkrjhp32s-libxml2-2.9.7-py/lib 
patching script interpreter paths in /nix/store/kin0y3b6ay1zqig42bb4rpqzkrjhp32s-libxml2-2.9.7-py
checking for references to /tmp/nix-build-libxml2-2.9.7.drv-0 in /nix/store/kin0y3b6ay1zqig42bb4rpqzkrjhp32s-libxml2-2.9.7-py...
Moving /nix/store/hw38hmfg7kyv6s2ypniwds70f0bdgcxs-libxml2-2.9.7-bin/bin/xml2-config to /nix/store/rslcsf7673j6zv00xmir0vv510lffkam-libxml2-2.9.7-dev/bin/xml2-config
rmdir: failed to remove '/nix/store/hw38hmfg7kyv6s2ypniwds70f0bdgcxs-libxml2-2.9.7-bin/bin': Directory not empty
Moving /nix/store/raxgcpqd485smrnnzajr7f3rrfx8kqpb-libxml2-2.9.7/lib/xml2Conf.sh to /nix/store/rslcsf7673j6zv00xmir0vv510lffkam-libxml2-2.9.7-dev/lib/xml2Conf.sh
rmdir: failed to remove '/nix/store/raxgcpqd485smrnnzajr7f3rrfx8kqpb-libxml2-2.9.7/lib': Directory not empty
Moving /nix/store/g2x7j8lgz7l572xal3bcjlprlli7rr8j-libxml2-2.9.7-man/share/man/man1 to /nix/store/hw38hmfg7kyv6s2ypniwds70f0bdgcxs-libxml2-2.9.7-bin/share/man/man1
rmdir: failed to remove '/nix/store/g2x7j8lgz7l572xal3bcjlprlli7rr8j-libxml2-2.9.7-man/share/man': Directory not empty
/nix/store/hw38hmfg7kyv6s2ypniwds70f0bdgcxs-libxml2-2.9.7-bin
```
