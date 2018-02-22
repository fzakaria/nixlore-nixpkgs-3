From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packagekit: 1.1.7 -> 1.1.8 (packagekit-qt: init at 1.0.1)
Date: Thu, 22 Feb 2018 07:47:57 +0000
Message-ID: <35316.c367594594@nixpkgs.nixlore.dev>
In-Reply-To: <35316@nixpkgs.nixlore.dev>
References: <35316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35316#issuecomment-367594594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35316&attempt_id=cfe21d0a-5de2-4ae9-9107-c0a0198cfdf9)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vibhsm1xqcynppngqlzihfwch6jwydha-packagekit-qt-1.0.1
shrinking /nix/store/vibhsm1xqcynppngqlzihfwch6jwydha-packagekit-qt-1.0.1/lib/libpackagekitqt5.so.1.0.1
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vibhsm1xqcynppngqlzihfwch6jwydha-packagekit-qt-1.0.1/lib
patching script interpreter paths in /nix/store/vibhsm1xqcynppngqlzihfwch6jwydha-packagekit-qt-1.0.1
checking for references to /build in /nix/store/vibhsm1xqcynppngqlzihfwch6jwydha-packagekit-qt-1.0.1...
postPatchMkspecs
/nix/store/mrp6j0j8n3p2804y56qzxalmlgaymmwr-packagekit-1.1.8
/nix/store/vibhsm1xqcynppngqlzihfwch6jwydha-packagekit-qt-1.0.1
```
