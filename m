From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttfautohint: 1.8.1 -> 1.8.2
Date: Wed, 08 Aug 2018 08:09:06 +0000
Message-ID: <44682.c411323854@nixpkgs.nixlore.dev>
In-Reply-To: <44682@nixpkgs.nixlore.dev>
References: <44682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44682#issuecomment-411323854
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44682&attempt_id=35ddf465-1138-474c-bd37-17fbc2129c42)

Attempted: ttfautohint

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/qqrz4bknmcg3pgxv78madzkkcfs4b517-ttfautohint-1.8.2
shrinking /nix/store/qqrz4bknmcg3pgxv78madzkkcfs4b517-ttfautohint-1.8.2/bin/ttfautohint
shrinking /nix/store/qqrz4bknmcg3pgxv78madzkkcfs4b517-ttfautohint-1.8.2/bin/ttfautohintGUI
shrinking /nix/store/qqrz4bknmcg3pgxv78madzkkcfs4b517-ttfautohint-1.8.2/lib/libttfautohint.so.1.0.1
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qqrz4bknmcg3pgxv78madzkkcfs4b517-ttfautohint-1.8.2/lib  /nix/store/qqrz4bknmcg3pgxv78madzkkcfs4b517-ttfautohint-1.8.2/bin
patching script interpreter paths in /nix/store/qqrz4bknmcg3pgxv78madzkkcfs4b517-ttfautohint-1.8.2
checking for references to /build in /nix/store/qqrz4bknmcg3pgxv78madzkkcfs4b517-ttfautohint-1.8.2...
postPatchMkspecs
/nix/store/qqrz4bknmcg3pgxv78madzkkcfs4b517-ttfautohint-1.8.2
```
