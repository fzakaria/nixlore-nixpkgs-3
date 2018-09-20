From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.libopenshot: 0.2.0 -> 0.2.1
Date: Thu, 20 Sep 2018 19:30:02 +0000
Message-ID: <47037.c423304696@nixpkgs.nixlore.dev>
In-Reply-To: <47037@nixpkgs.nixlore.dev>
References: <47037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47037#issuecomment-423304696
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47037&attempt_id=9e2eabef-0cbe-4c42-9601-1b1f384c8125)

Attempted: libsForQt5.libopenshot

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3l0bhf1m6bxlryaxazqhy6962k6isml0-libopenshot-0.2.1
shrinking /nix/store/3l0bhf1m6bxlryaxazqhy6962k6isml0-libopenshot-0.2.1/lib/libopenshot.so.0.2.1
shrinking /nix/store/3l0bhf1m6bxlryaxazqhy6962k6isml0-libopenshot-0.2.1/lib/python3.6/site-packages/_openshot.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3l0bhf1m6bxlryaxazqhy6962k6isml0-libopenshot-0.2.1/lib
patching script interpreter paths in /nix/store/3l0bhf1m6bxlryaxazqhy6962k6isml0-libopenshot-0.2.1
checking for references to /build in /nix/store/3l0bhf1m6bxlryaxazqhy6962k6isml0-libopenshot-0.2.1...
postPatchMkspecs
/nix/store/3l0bhf1m6bxlryaxazqhy6962k6isml0-libopenshot-0.2.1
```
