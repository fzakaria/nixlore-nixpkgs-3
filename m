From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaLib: 1.1.6 -> 1.1.7
Date: Sat, 27 Oct 2018 11:26:13 +0000
Message-ID: <49235.c433612420@nixpkgs.nixlore.dev>
In-Reply-To: <49235@nixpkgs.nixlore.dev>
References: <49235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49235#issuecomment-433612420
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49235&attempt_id=5eae5714-fd7b-4c2b-a638-7e007b3f4454)

Attempted: alsaLib

Partial log (click to expand)
```
shrinking /nix/store/vqdjw97iyj8xi7il667pj03cdwvj13ka-alsa-lib-1.1.7/lib/libasound.so.2.0.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vqdjw97iyj8xi7il667pj03cdwvj13ka-alsa-lib-1.1.7/lib  /nix/store/vqdjw97iyj8xi7il667pj03cdwvj13ka-alsa-lib-1.1.7/bin
patching script interpreter paths in /nix/store/vqdjw97iyj8xi7il667pj03cdwvj13ka-alsa-lib-1.1.7
checking for references to /build in /nix/store/vqdjw97iyj8xi7il667pj03cdwvj13ka-alsa-lib-1.1.7...
shrinking RPATHs of ELF executables and libraries in /nix/store/9rmbsy5a0r6id8v53dg2xjzbvffxbfsp-alsa-lib-1.1.7-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9rmbsy5a0r6id8v53dg2xjzbvffxbfsp-alsa-lib-1.1.7-dev/lib
patching script interpreter paths in /nix/store/9rmbsy5a0r6id8v53dg2xjzbvffxbfsp-alsa-lib-1.1.7-dev
checking for references to /build in /nix/store/9rmbsy5a0r6id8v53dg2xjzbvffxbfsp-alsa-lib-1.1.7-dev...
```
