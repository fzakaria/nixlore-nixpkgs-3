From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Drop gnome3.gconf
Date: Mon, 09 Jul 2018 23:43:30 +0000
Message-ID: <43268.c403653682@nixpkgs.nixlore.dev>
In-Reply-To: <43268@nixpkgs.nixlore.dev>
References: <43268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43268#issuecomment-403653682
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43268&attempt_id=403fa15c-fe6e-4eb9-a735-472713029641)

Attempted: gnome2.GConf

Partial log (click to expand)
```
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wxzxmgzw3g443hxr5mspgi3gqdgq0z9v-gconf-3.2.6-dev/lib
patching script interpreter paths in /nix/store/wxzxmgzw3g443hxr5mspgi3gqdgq0z9v-gconf-3.2.6-dev
checking for references to /build in /nix/store/wxzxmgzw3g443hxr5mspgi3gqdgq0z9v-gconf-3.2.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/f9g6xfdksrcw0f4gl3r1f5kbsy7irmzw-gconf-3.2.6-man
gzipping man pages under /nix/store/f9g6xfdksrcw0f4gl3r1f5kbsy7irmzw-gconf-3.2.6-man/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/f9g6xfdksrcw0f4gl3r1f5kbsy7irmzw-gconf-3.2.6-man
checking for references to /build in /nix/store/f9g6xfdksrcw0f4gl3r1f5kbsy7irmzw-gconf-3.2.6-man...
/nix/store/w4kijbq7hn3pp62cgh0fhirl3cfd2g8g-gconf-3.2.6
```
