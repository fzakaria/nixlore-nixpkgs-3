From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitvcs: 0.16 -> 0.17.1
Date: Wed, 28 Feb 2018 17:39:58 +0000
Message-ID: <35987.c369319873@nixpkgs.nixlore.dev>
In-Reply-To: <35987@nixpkgs.nixlore.dev>
References: <35987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35987#issuecomment-369319873
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35987&attempt_id=aa74cb89-3ef4-4ad6-bb7e-836c723daac6)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hbvx79vrz5nc4yx90l05na6bnx2wmi0c-rabbitvcs-0.17.1/lib
patching script interpreter paths in /nix/store/hbvx79vrz5nc4yx90l05na6bnx2wmi0c-rabbitvcs-0.17.1
checking for references to /build in /nix/store/hbvx79vrz5nc4yx90l05na6bnx2wmi0c-rabbitvcs-0.17.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/bnfw2856r6xjm8kfcy9wqhql39ljimch-rabbitvcs-0.17.1-cli
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bnfw2856r6xjm8kfcy9wqhql39ljimch-rabbitvcs-0.17.1-cli/bin
patching script interpreter paths in /nix/store/bnfw2856r6xjm8kfcy9wqhql39ljimch-rabbitvcs-0.17.1-cli
checking for references to /build in /nix/store/bnfw2856r6xjm8kfcy9wqhql39ljimch-rabbitvcs-0.17.1-cli...
/nix/store/hbvx79vrz5nc4yx90l05na6bnx2wmi0c-rabbitvcs-0.17.1
```
