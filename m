From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl-sdr: 0.5.4 -> 0.6.0
Date: Fri, 05 Oct 2018 08:32:07 +0000
Message-ID: <47907.c427287653@nixpkgs.nixlore.dev>
In-Reply-To: <47907@nixpkgs.nixlore.dev>
References: <47907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47907#issuecomment-427287653
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47907&attempt_id=69e7cb03-17af-4f47-8dac-a902639a3602)

Attempted: rtl-sdr

Partial log (click to expand)
```
shrinking /nix/store/6xk1jg0402qnpy1gbalw8pas2ipbn7p2-rtl-sdr-0.6.0/bin/rtl_fm
shrinking /nix/store/6xk1jg0402qnpy1gbalw8pas2ipbn7p2-rtl-sdr-0.6.0/bin/rtl_tcp
shrinking /nix/store/6xk1jg0402qnpy1gbalw8pas2ipbn7p2-rtl-sdr-0.6.0/bin/rtl_sdr
shrinking /nix/store/6xk1jg0402qnpy1gbalw8pas2ipbn7p2-rtl-sdr-0.6.0/bin/rtl_adsb
shrinking /nix/store/6xk1jg0402qnpy1gbalw8pas2ipbn7p2-rtl-sdr-0.6.0/lib/librtlsdr.so.0.6.0
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6xk1jg0402qnpy1gbalw8pas2ipbn7p2-rtl-sdr-0.6.0/lib  /nix/store/6xk1jg0402qnpy1gbalw8pas2ipbn7p2-rtl-sdr-0.6.0/bin
patching script interpreter paths in /nix/store/6xk1jg0402qnpy1gbalw8pas2ipbn7p2-rtl-sdr-0.6.0
checking for references to /build in /nix/store/6xk1jg0402qnpy1gbalw8pas2ipbn7p2-rtl-sdr-0.6.0...
/nix/store/6xk1jg0402qnpy1gbalw8pas2ipbn7p2-rtl-sdr-0.6.0
```
