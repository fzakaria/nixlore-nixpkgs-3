From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirp: 20180815 -> 20180906
Date: Tue, 25 Sep 2018 14:26:21 +0000
Message-ID: <47323.c424365059@nixpkgs.nixlore.dev>
In-Reply-To: <47323@nixpkgs.nixlore.dev>
References: <47323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47323#issuecomment-424365059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47323&attempt_id=292ec02c-3b5e-49c2-82ad-1e6c7ff23416)

Attempted: chirp

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/446gi8cw8ga4506zh5cvy83j4bmzi40j-chirp-daily-20180906
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/446gi8cw8ga4506zh5cvy83j4bmzi40j-chirp-daily-20180906/bin
patching script interpreter paths in /nix/store/446gi8cw8ga4506zh5cvy83j4bmzi40j-chirp-daily-20180906
/nix/store/446gi8cw8ga4506zh5cvy83j4bmzi40j-chirp-daily-20180906/share/chirp/chirpw: interpreter directive changed from "/usr/bin/env python" to "/nix/store/bp1c65zbbw6jfjws77pbgw48mjfmk9x3-python-2.7.15/bin/python"
/nix/store/446gi8cw8ga4506zh5cvy83j4bmzi40j-chirp-daily-20180906/share/chirp/rpttool: interpreter directive changed from "/usr/bin/env python" to "/nix/store/bp1c65zbbw6jfjws77pbgw48mjfmk9x3-python-2.7.15/bin/python"
checking for references to /build in /nix/store/446gi8cw8ga4506zh5cvy83j4bmzi40j-chirp-daily-20180906...
/nix/store/446gi8cw8ga4506zh5cvy83j4bmzi40j-chirp-daily-20180906
```
