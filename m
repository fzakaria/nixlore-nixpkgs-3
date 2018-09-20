From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpxsee: 5.17 -> 5.18
Date: Thu, 20 Sep 2018 20:47:57 +0000
Message-ID: <47052.c423327806@nixpkgs.nixlore.dev>
In-Reply-To: <47052@nixpkgs.nixlore.dev>
References: <47052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47052#issuecomment-423327806
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47052&attempt_id=0a1d7a62-e859-4981-b258-7e43c6d6e885)

Attempted: gpxsee

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1833yv2chfpv9f66ymsgcvp2nb5nhmh3-gpxsee-5.18
shrinking /nix/store/1833yv2chfpv9f66ymsgcvp2nb5nhmh3-gpxsee-5.18/bin/GPXSee
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1833yv2chfpv9f66ymsgcvp2nb5nhmh3-gpxsee-5.18/bin
patching script interpreter paths in /nix/store/1833yv2chfpv9f66ymsgcvp2nb5nhmh3-gpxsee-5.18
checking for references to /build in /nix/store/1833yv2chfpv9f66ymsgcvp2nb5nhmh3-gpxsee-5.18...
postPatchMkspecs
postPatchMkspecs
/nix/store/1833yv2chfpv9f66ymsgcvp2nb5nhmh3-gpxsee-5.18
```
