From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appstream: 0.12.2 -> 0.12.3
Date: Sun, 11 Nov 2018 00:30:40 +0000
Message-ID: <50196.c437633145@nixpkgs.nixlore.dev>
In-Reply-To: <50196@nixpkgs.nixlore.dev>
References: <50196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50196#issuecomment-437633145
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50196&attempt_id=3233393b-7b32-49b4-ad09-c8caedd8da9a)

Attempted: appstream-qt, meteo

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/if84hj1hc38zwdl71a1zry6w1j5anqwc-appstream-qt-0.12.3
shrinking /nix/store/if84hj1hc38zwdl71a1zry6w1j5anqwc-appstream-qt-0.12.3/lib/libAppStreamQt.so.0.12.2
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/if84hj1hc38zwdl71a1zry6w1j5anqwc-appstream-qt-0.12.3/lib
patching script interpreter paths in /nix/store/if84hj1hc38zwdl71a1zry6w1j5anqwc-appstream-qt-0.12.3
checking for references to /build in /nix/store/if84hj1hc38zwdl71a1zry6w1j5anqwc-appstream-qt-0.12.3...
postPatchMkspecs
postPatchMkspecs
/nix/store/if84hj1hc38zwdl71a1zry6w1j5anqwc-appstream-qt-0.12.3
/nix/store/v3y4b0w10j09zljxmi9jfz2bdc27r23b-meteo-0.8.5
```
