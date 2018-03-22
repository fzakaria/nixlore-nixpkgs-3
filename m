From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetype: fix freetype-config
Date: Thu, 22 Mar 2018 23:31:13 +0000
Message-ID: <37669.c375491220@nixpkgs.nixlore.dev>
In-Reply-To: <37669@nixpkgs.nixlore.dev>
References: <37669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37669#issuecomment-375491220
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37669&attempt_id=9080cff6-ab1c-4dd5-b5b9-bb837ea247a6)

Attempted: freetype

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/biqhz6gswjz5llwb0zhh64cllv09pii1-freetype-2.9/lib
patching script interpreter paths in /nix/store/biqhz6gswjz5llwb0zhh64cllv09pii1-freetype-2.9
checking for references to /build in /nix/store/biqhz6gswjz5llwb0zhh64cllv09pii1-freetype-2.9...
shrinking RPATHs of ELF executables and libraries in /nix/store/lm4adjljp3ni3pad32k8vxi12i5p66f6-freetype-2.9-dev
strip is /nix/store/v4mdyzyvl3adg3wsr7v0z5l3sp192kin-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lm4adjljp3ni3pad32k8vxi12i5p66f6-freetype-2.9-dev/lib  /nix/store/lm4adjljp3ni3pad32k8vxi12i5p66f6-freetype-2.9-dev/bin
patching script interpreter paths in /nix/store/lm4adjljp3ni3pad32k8vxi12i5p66f6-freetype-2.9-dev
/nix/store/lm4adjljp3ni3pad32k8vxi12i5p66f6-freetype-2.9-dev/bin/.freetype-config-wrapped: interpreter directive changed from " /bin/sh" to "/nix/store/y8hqspzivshdj266b32a6iax2fxj6clp-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/lm4adjljp3ni3pad32k8vxi12i5p66f6-freetype-2.9-dev...
/nix/store/biqhz6gswjz5llwb0zhh64cllv09pii1-freetype-2.9
```
