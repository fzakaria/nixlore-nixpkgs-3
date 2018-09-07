From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbsd: 0.8.7 -> 0.9.1
Date: Fri, 07 Sep 2018 01:55:24 +0000
Message-ID: <46257.c419295718@nixpkgs.nixlore.dev>
In-Reply-To: <46257@nixpkgs.nixlore.dev>
References: <46257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46257#issuecomment-419295718
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46257&attempt_id=c6409379-c7d4-40a7-8cb5-a1221d1ee711)

Attempted: libbsd

Partial log (click to expand)
```
patching file src/getentropy.c
patching file src/hash/sha512.h
patching file src/hash/sha512c.c
patching file src/nlist.c
patching file src/setproctitle.c
patching file src/strlcat.c
patching file src/strlcpy.c
patching file src/strmode.c
builder for '/nix/store/h49s7jg9d8id5wvx2fr0662665drvrld-libbsd-0.9.1.drv' failed with exit code 1
error: build of '/nix/store/h49s7jg9d8id5wvx2fr0662665drvrld-libbsd-0.9.1.drv' failed
```
