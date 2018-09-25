From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] can-isotp: init at 20180629
Date: Tue, 25 Sep 2018 04:24:19 +0000
Message-ID: <45767.c424202986@nixpkgs.nixlore.dev>
In-Reply-To: <45767@nixpkgs.nixlore.dev>
References: <45767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45767#issuecomment-424202986
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45767&attempt_id=95f569e6-3d3a-4ba7-9ad4-34fa45dcff0d)

Attempted: linuxPackages.can-isotp

Partial log (click to expand)
```
  INSTALL /build/source/net/can/can-isotp.ko
  DEPMOD  4.14.71
make[1]: Leaving directory '/nix/store/bysvmgnj3yqwz7hkrzq1hrhmw8a104ja-linux-4.14.71-dev/lib/modules/4.14.71/build'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dzhr25pfwqk7rsmgrxx69gdxr15kkpv0-can-isotp-20180629
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dzhr25pfwqk7rsmgrxx69gdxr15kkpv0-can-isotp-20180629/lib
patching script interpreter paths in /nix/store/dzhr25pfwqk7rsmgrxx69gdxr15kkpv0-can-isotp-20180629
checking for references to /build in /nix/store/dzhr25pfwqk7rsmgrxx69gdxr15kkpv0-can-isotp-20180629...
/nix/store/dzhr25pfwqk7rsmgrxx69gdxr15kkpv0-can-isotp-20180629
```
