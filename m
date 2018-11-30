From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] accounts-sso updates
Date: Fri, 30 Nov 2018 19:17:17 +0000
Message-ID: <51263.c443309629@nixpkgs.nixlore.dev>
In-Reply-To: <51263@nixpkgs.nixlore.dev>
References: <51263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51263#issuecomment-443309629
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51263&attempt_id=e79a45d8-fa24-4105-9f4c-1553cd8a2c31)

Attempted: gsignond, libsignon-glib

Partial log (click to expand)
```
checking for references to /build/ in /nix/store/q45ag65nqw1wy891sr8qh3apgz6r552d-gsignond-1.2.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/8aky5x4gga8rc3nni6j2zg5xp3f418ln-gsignond-1.2.0-devdoc
shrinking RPATHs of ELF executables and libraries in /nix/store/vixvyi8lyqdncvvvflzd8n9q7jvq5h6k-libsignon-glib-2.1-py
strip is /nix/store/bbla06nbjnpi55x9b3zm945vq1mf5fbh-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vixvyi8lyqdncvvvflzd8n9q7jvq5h6k-libsignon-glib-2.1-py/lib
patching script interpreter paths in /nix/store/vixvyi8lyqdncvvvflzd8n9q7jvq5h6k-libsignon-glib-2.1-py
strip is /nix/store/bbla06nbjnpi55x9b3zm945vq1mf5fbh-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8aky5x4gga8rc3nni6j2zg5xp3f418ln-gsignond-1.2.0-devdoc
checking for references to /build/ in /nix/store/vixvyi8lyqdncvvvflzd8n9q7jvq5h6k-libsignon-glib-2.1-py...
checking for references to /build/ in /nix/store/8aky5x4gga8rc3nni6j2zg5xp3f418ln-gsignond-1.2.0-devdoc...
```
