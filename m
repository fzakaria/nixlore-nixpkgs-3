From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: backport fix for CVE-2018-1000168 [18.03]
Date: Mon, 09 Jul 2018 21:46:05 +0000
Message-ID: <42888.c403630697@nixpkgs.nixlore.dev>
In-Reply-To: <42888@nixpkgs.nixlore.dev>
References: <42888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42888#issuecomment-403630697
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42888&attempt_id=396ddcc1-8cb0-4ecb-8362-d4cdc306fa89)

Attempted: nghttp2

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0k7g6vg48ik9sqkib4v9kpb3vmgnxmiz-nghttp2-1.24.0-dev/lib
patching script interpreter paths in /nix/store/0k7g6vg48ik9sqkib4v9kpb3vmgnxmiz-nghttp2-1.24.0-dev
checking for references to /build in /nix/store/0k7g6vg48ik9sqkib4v9kpb3vmgnxmiz-nghttp2-1.24.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/6c7am8wxs81aafvxqdsrv3wlw70m08kg-nghttp2-1.24.0-lib
shrinking /nix/store/6c7am8wxs81aafvxqdsrv3wlw70m08kg-nghttp2-1.24.0-lib/lib/libnghttp2.so.14.13.3
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6c7am8wxs81aafvxqdsrv3wlw70m08kg-nghttp2-1.24.0-lib/lib
patching script interpreter paths in /nix/store/6c7am8wxs81aafvxqdsrv3wlw70m08kg-nghttp2-1.24.0-lib
checking for references to /build in /nix/store/6c7am8wxs81aafvxqdsrv3wlw70m08kg-nghttp2-1.24.0-lib...
```
