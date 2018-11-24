From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.34.0 -> 1.35.0
Date: Sat, 24 Nov 2018 02:10:06 +0000
Message-ID: <50978.c441337490@nixpkgs.nixlore.dev>
In-Reply-To: <50978@nixpkgs.nixlore.dev>
References: <50978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50978#issuecomment-441337490
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50978&attempt_id=bd50ac0c-e94a-4957-b96b-8ca9801b4d94)

Attempted: nghttp2

Partial log (click to expand)
```
strip is /nix/store/br51frm28n8n85bs9wrcx6g8rpa42ain-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qg5pkd21j3mzp34a26xb23yhrjgg2i5w-nghttp2-1.35.0-dev/lib
patching script interpreter paths in /nix/store/qg5pkd21j3mzp34a26xb23yhrjgg2i5w-nghttp2-1.35.0-dev
checking for references to /build/ in /nix/store/qg5pkd21j3mzp34a26xb23yhrjgg2i5w-nghttp2-1.35.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/bsfh4bzxxaq5fz0ddxzvd1dkgddlz5yv-nghttp2-1.35.0-lib
shrinking /nix/store/bsfh4bzxxaq5fz0ddxzvd1dkgddlz5yv-nghttp2-1.35.0-lib/lib/libnghttp2.so.14.17.1
strip is /nix/store/br51frm28n8n85bs9wrcx6g8rpa42ain-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bsfh4bzxxaq5fz0ddxzvd1dkgddlz5yv-nghttp2-1.35.0-lib/lib
patching script interpreter paths in /nix/store/bsfh4bzxxaq5fz0ddxzvd1dkgddlz5yv-nghttp2-1.35.0-lib
checking for references to /build/ in /nix/store/bsfh4bzxxaq5fz0ddxzvd1dkgddlz5yv-nghttp2-1.35.0-lib...
```
