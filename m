From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] accounts-sso updates
Date: Fri, 30 Nov 2018 03:21:30 +0000
Message-ID: <51263.c443077712@nixpkgs.nixlore.dev>
In-Reply-To: <51263@nixpkgs.nixlore.dev>
References: <51263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51263#issuecomment-443077712
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51263&attempt_id=4a4122f4-8d70-4372-abf9-9c6a58b2d280)

Attempted: gsignond, libsignon-glib

Partial log (click to expand)
```
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/kng70qv7x30nj179rbsikcc32397w8p3-libsignon-glib-2.1-devdoc
checking for references to /build in /nix/store/kng70qv7x30nj179rbsikcc32397w8p3-libsignon-glib-2.1-devdoc...
shrinking RPATHs of ELF executables and libraries in /nix/store/pfgnxx899yv3wh16830asgz0pw0smb1l-libsignon-glib-2.1-py
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pfgnxx899yv3wh16830asgz0pw0smb1l-libsignon-glib-2.1-py/lib
patching script interpreter paths in /nix/store/pfgnxx899yv3wh16830asgz0pw0smb1l-libsignon-glib-2.1-py
checking for references to /build in /nix/store/pfgnxx899yv3wh16830asgz0pw0smb1l-libsignon-glib-2.1-py...
/nix/store/7c90j0fxj18mhrz8wszl4njc6zkifkx3-gsignond-1.2.0
/nix/store/rs2j0grycyzg5bs6wl5ip948xjffrnff-libsignon-glib-2.1
```
