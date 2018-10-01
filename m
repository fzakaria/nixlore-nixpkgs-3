From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.12.0 -> 0.12.3
Date: Mon, 01 Oct 2018 15:27:02 +0000
Message-ID: <47599.c425950015@nixpkgs.nixlore.dev>
In-Reply-To: <47599@nixpkgs.nixlore.dev>
References: <47599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47599#issuecomment-425950015
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47599&attempt_id=f0c076a4-3c22-4298-ace6-edf9348a9bd0)

Attempted: kitty

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xawja8gq13qw097n7gfwpqlhhsd1mlz8-kitty-0.12.3/lib  /nix/store/xawja8gq13qw097n7gfwpqlhhsd1mlz8-kitty-0.12.3/bin
patching script interpreter paths in /nix/store/xawja8gq13qw097n7gfwpqlhhsd1mlz8-kitty-0.12.3
/nix/store/xawja8gq13qw097n7gfwpqlhhsd1mlz8-kitty-0.12.3/lib/kitty/kitty/launcher/kitty: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/s3nl02c26303mfjvaaxnc19f8ks9hc8c-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/xawja8gq13qw097n7gfwpqlhhsd1mlz8-kitty-0.12.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/1y4jk2g0bbmkw6igxznrfj3lk1n80s51-kitty-0.12.3-terminfo
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1y4jk2g0bbmkw6igxznrfj3lk1n80s51-kitty-0.12.3-terminfo
checking for references to /build in /nix/store/1y4jk2g0bbmkw6igxznrfj3lk1n80s51-kitty-0.12.3-terminfo...
/nix/store/xawja8gq13qw097n7gfwpqlhhsd1mlz8-kitty-0.12.3
```
