From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.8.0 -> 0.8.2
Date: Mon, 19 Mar 2018 23:26:01 +0000
Message-ID: <37394.c374419970@nixpkgs.nixlore.dev>
In-Reply-To: <37394@nixpkgs.nixlore.dev>
References: <37394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37394#issuecomment-374419970
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37394&attempt_id=993a1834-5217-4583-916c-3b9baeece9b2)

Attempted: kitty

Partial log (click to expand)
```
shrinking /nix/store/is57k9m7wyxlas78v036rxghv1iwpma6-kitty-0.8.2/bin/.kitty-wrapped
shrinking /nix/store/is57k9m7wyxlas78v036rxghv1iwpma6-kitty-0.8.2/lib/kitty/kittens/unicode_input/unicode_names.so
shrinking /nix/store/is57k9m7wyxlas78v036rxghv1iwpma6-kitty-0.8.2/lib/kitty/kitty/fast_data_types.so
shrinking /nix/store/is57k9m7wyxlas78v036rxghv1iwpma6-kitty-0.8.2/lib/kitty/kitty/glfw-x11.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/is57k9m7wyxlas78v036rxghv1iwpma6-kitty-0.8.2/lib  /nix/store/is57k9m7wyxlas78v036rxghv1iwpma6-kitty-0.8.2/bin
patching script interpreter paths in /nix/store/is57k9m7wyxlas78v036rxghv1iwpma6-kitty-0.8.2
/nix/store/is57k9m7wyxlas78v036rxghv1iwpma6-kitty-0.8.2/lib/kitty/kitty/launcher/kitty: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/b8gd0cbvkm59x8flbc53bvsvmskyig5a-python3-3.6.4/bin/python3"
checking for references to /tmp/nix-build-kitty-0.8.2.drv-0 in /nix/store/is57k9m7wyxlas78v036rxghv1iwpma6-kitty-0.8.2...
/nix/store/is57k9m7wyxlas78v036rxghv1iwpma6-kitty-0.8.2
```
