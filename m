From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: 0.64.0 -> 0.65.0
Date: Sat, 19 May 2018 20:19:16 +0000
Message-ID: <40786.c390430054@nixpkgs.nixlore.dev>
In-Reply-To: <40786@nixpkgs.nixlore.dev>
References: <40786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40786#issuecomment-390430054
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40786&attempt_id=a26a82ec-96ad-4bd6-a6cc-f380266912b3)

Attempted: poppler

Partial log (click to expand)
```
shrinking /nix/store/k13kkn6jgk69rjdarg1ggrw1y8dncb4b-poppler-glib-0.65.0/lib/libpoppler-cpp.so.0.5.0
strip is /nix/store/mgyvr3kil9qv0mywikpi0dbli061bpg4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k13kkn6jgk69rjdarg1ggrw1y8dncb4b-poppler-glib-0.65.0/lib
patching script interpreter paths in /nix/store/k13kkn6jgk69rjdarg1ggrw1y8dncb4b-poppler-glib-0.65.0
checking for references to /build in /nix/store/k13kkn6jgk69rjdarg1ggrw1y8dncb4b-poppler-glib-0.65.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/xq0sbz8x5ccs6l3dwczgqxryriy4pl9x-poppler-glib-0.65.0-dev
strip is /nix/store/mgyvr3kil9qv0mywikpi0dbli061bpg4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xq0sbz8x5ccs6l3dwczgqxryriy4pl9x-poppler-glib-0.65.0-dev/lib
patching script interpreter paths in /nix/store/xq0sbz8x5ccs6l3dwczgqxryriy4pl9x-poppler-glib-0.65.0-dev
checking for references to /build in /nix/store/xq0sbz8x5ccs6l3dwczgqxryriy4pl9x-poppler-glib-0.65.0-dev...
```
