From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: add static output
Date: Wed, 13 Jun 2018 07:59:48 +0000
Message-ID: <41915.c396849709@nixpkgs.nixlore.dev>
In-Reply-To: <41915@nixpkgs.nixlore.dev>
References: <41915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41915#issuecomment-396849709
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41915&attempt_id=31408f9c-dac9-4eea-99fb-b20ff5bf48f9)

Attempted: libxml2.static

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/n73h3w82qs8igahzv74z77nxgpa8jdz6-libxml2-2.9.8-py/lib
patching script interpreter paths in /nix/store/n73h3w82qs8igahzv74z77nxgpa8jdz6-libxml2-2.9.8-py
checking for references to /build in /nix/store/n73h3w82qs8igahzv74z77nxgpa8jdz6-libxml2-2.9.8-py...
Moving /nix/store/m6cl86dhdf0hmz4d8a0jsv3nkdlfnzqs-libxml2-2.9.8-bin/bin/xml2-config to /nix/store/iqr7nzrckib9mzbpqa8cmxvp1dplawhy-libxml2-2.9.8-dev/bin/xml2-config
rmdir: failed to remove '/nix/store/m6cl86dhdf0hmz4d8a0jsv3nkdlfnzqs-libxml2-2.9.8-bin/bin': Directory not empty
Moving /nix/store/zlj8hcqsyc6r7i83d2fv5lb1sf9inqjr-libxml2-2.9.8/lib/xml2Conf.sh to /nix/store/iqr7nzrckib9mzbpqa8cmxvp1dplawhy-libxml2-2.9.8-dev/lib/xml2Conf.sh
rmdir: failed to remove '/nix/store/zlj8hcqsyc6r7i83d2fv5lb1sf9inqjr-libxml2-2.9.8/lib': Directory not empty
Moving /nix/store/qkcxm78n652r48sq6x2nla8j8mf3347i-libxml2-2.9.8-man/share/man/man1 to /nix/store/m6cl86dhdf0hmz4d8a0jsv3nkdlfnzqs-libxml2-2.9.8-bin/share/man/man1
rmdir: failed to remove '/nix/store/qkcxm78n652r48sq6x2nla8j8mf3347i-libxml2-2.9.8-man/share/man': Directory not empty
/nix/store/vx03jl3sqqy145jgwvy61ziq2jvfrwbf-libxml2-2.9.8-static
```
