From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwps: 0.4.3 -> 0.4.8
Date: Tue, 27 Feb 2018 06:28:27 +0000
Message-ID: <35817.c368761679@nixpkgs.nixlore.dev>
In-Reply-To: <35817@nixpkgs.nixlore.dev>
References: <35817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35817#issuecomment-368761679
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35817&attempt_id=a14db7ba-731c-4184-846d-e385a3457b2d)

Partial log (click to expand)
```
shrinking /nix/store/4jh4miwvph3xby80wpgf513pwka08igs-libwps-0.4.8/bin/wks2csv
shrinking /nix/store/4jh4miwvph3xby80wpgf513pwka08igs-libwps-0.4.8/bin/wps2text
shrinking /nix/store/4jh4miwvph3xby80wpgf513pwka08igs-libwps-0.4.8/bin/wps2raw
shrinking /nix/store/4jh4miwvph3xby80wpgf513pwka08igs-libwps-0.4.8/bin/wps2html
shrinking /nix/store/4jh4miwvph3xby80wpgf513pwka08igs-libwps-0.4.8/lib/libwps-0.4.so.4.0.8
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4jh4miwvph3xby80wpgf513pwka08igs-libwps-0.4.8/lib  /nix/store/4jh4miwvph3xby80wpgf513pwka08igs-libwps-0.4.8/bin
patching script interpreter paths in /nix/store/4jh4miwvph3xby80wpgf513pwka08igs-libwps-0.4.8
checking for references to /build in /nix/store/4jh4miwvph3xby80wpgf513pwka08igs-libwps-0.4.8...
/nix/store/4jh4miwvph3xby80wpgf513pwka08igs-libwps-0.4.8
```
