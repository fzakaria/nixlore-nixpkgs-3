From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpxsee: 5.17 -> 5.18
Date: Thu, 20 Sep 2018 20:54:17 +0000
Message-ID: <47052.c423329693@nixpkgs.nixlore.dev>
In-Reply-To: <47052@nixpkgs.nixlore.dev>
References: <47052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47052#issuecomment-423329693
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47052&attempt_id=0b3c0d80-23d2-439d-b562-93cb9e5f6733)

Attempted: gpxsee

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3250pf0wrx0vv52bjkd6c86s4gbazjch-gpxsee-5.18
shrinking /nix/store/3250pf0wrx0vv52bjkd6c86s4gbazjch-gpxsee-5.18/bin/GPXSee
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3250pf0wrx0vv52bjkd6c86s4gbazjch-gpxsee-5.18/bin
patching script interpreter paths in /nix/store/3250pf0wrx0vv52bjkd6c86s4gbazjch-gpxsee-5.18
checking for references to /build in /nix/store/3250pf0wrx0vv52bjkd6c86s4gbazjch-gpxsee-5.18...
postPatchMkspecs
postPatchMkspecs
/nix/store/3250pf0wrx0vv52bjkd6c86s4gbazjch-gpxsee-5.18
```
