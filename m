From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlibm: 0.5.4 -> 0.5.5
Date: Fri, 09 Mar 2018 13:18:25 +0000
Message-ID: <36640.c371809674@nixpkgs.nixlore.dev>
In-Reply-To: <36640@nixpkgs.nixlore.dev>
References: <36640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36640#issuecomment-371809674
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36640&attempt_id=f3dec0b7-85aa-42f5-a6fd-866de28b097f)

Partial log (click to expand)
```
cp -f -a include/*.h /nix/store/cddhgvc1p28ab19jss53s3dvwqsi63lh-openlibm-0.5.5/include/openlibm
cp -f -a src/*.h /nix/store/cddhgvc1p28ab19jss53s3dvwqsi63lh-openlibm-0.5.5/include/openlibm
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cddhgvc1p28ab19jss53s3dvwqsi63lh-openlibm-0.5.5
shrinking /nix/store/cddhgvc1p28ab19jss53s3dvwqsi63lh-openlibm-0.5.5/lib/libopenlibm.so.2.4
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cddhgvc1p28ab19jss53s3dvwqsi63lh-openlibm-0.5.5/lib
patching script interpreter paths in /nix/store/cddhgvc1p28ab19jss53s3dvwqsi63lh-openlibm-0.5.5
checking for references to /build in /nix/store/cddhgvc1p28ab19jss53s3dvwqsi63lh-openlibm-0.5.5...
/nix/store/cddhgvc1p28ab19jss53s3dvwqsi63lh-openlibm-0.5.5
```
