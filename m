From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add documentation for weechat
Date: Wed, 04 Apr 2018 13:19:22 +0000
Message-ID: <38428.c378596745@nixpkgs.nixlore.dev>
In-Reply-To: <38428@nixpkgs.nixlore.dev>
References: <38428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38428#issuecomment-378596745
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38428&attempt_id=ea7896f1-1d5a-41ee-9426-ee7365583e27)

Attempted: weechat

Partial log (click to expand)
```
checking for references to /build in /nix/store/7xbww5qxgdahjhji155p6h6nxkbjrpvz-weechat-2.0-lua...
shrinking RPATHs of ELF executables and libraries in /nix/store/q5d0rzzd9zvfh04harrmxpvyklc8f1cw-weechat-2.0-python
shrinking /nix/store/q5d0rzzd9zvfh04harrmxpvyklc8f1cw-weechat-2.0-python/lib/weechat/plugins/python.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/q5d0rzzd9zvfh04harrmxpvyklc8f1cw-weechat-2.0-python/lib
patching script interpreter paths in /nix/store/q5d0rzzd9zvfh04harrmxpvyklc8f1cw-weechat-2.0-python
checking for references to /build in /nix/store/q5d0rzzd9zvfh04harrmxpvyklc8f1cw-weechat-2.0-python...
building '/nix/store/04i3hf29gynk902qsxyk7mibwskcr7dv-weechat-plugins.drv'...
building '/nix/store/hhvi97gciiakg9prg97zkpp31wv422jc-weechat.drv'...
/nix/store/80b09f4ircy1k80j99wjvj1hb9ffi1by-weechat
```
