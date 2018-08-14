From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redshift/geoclue/localtime: progress in fixing agent confusion
Date: Tue, 14 Aug 2018 15:12:45 +0000
Message-ID: <44820.c412907281@nixpkgs.nixlore.dev>
In-Reply-To: <44820@nixpkgs.nixlore.dev>
References: <44820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44820#issuecomment-412907281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44820&attempt_id=58932013-f4d0-4235-86cc-4d913725f890)

Attempted: geoclue2

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/bl389i8232wd9z242xjjgpnpv2bh3j6j-geoclue-2.4.12-dev
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bl389i8232wd9z242xjjgpnpv2bh3j6j-geoclue-2.4.12-dev/lib
patching script interpreter paths in /nix/store/bl389i8232wd9z242xjjgpnpv2bh3j6j-geoclue-2.4.12-dev
checking for references to /build in /nix/store/bl389i8232wd9z242xjjgpnpv2bh3j6j-geoclue-2.4.12-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/vn3khi9sf1i20zbwgwi5gq3v38dgmz6r-geoclue-2.4.12-devdoc
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vn3khi9sf1i20zbwgwi5gq3v38dgmz6r-geoclue-2.4.12-devdoc
checking for references to /build in /nix/store/vn3khi9sf1i20zbwgwi5gq3v38dgmz6r-geoclue-2.4.12-devdoc...
/nix/store/qa8jd3dm8qci5p4yjgn36ndm4z8yk63p-geoclue-2.4.12
```
