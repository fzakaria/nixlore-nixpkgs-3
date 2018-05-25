From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.9.1 -> 0.10.1
Date: Fri, 25 May 2018 10:48:32 +0000
Message-ID: <41076.c392015967@nixpkgs.nixlore.dev>
In-Reply-To: <41076@nixpkgs.nixlore.dev>
References: <41076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41076#issuecomment-392015967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41076&attempt_id=cae257a1-29c8-4dd5-b046-a934bd8853cb)

Attempted: kitty

Partial log (click to expand)
```
shrinking /nix/store/1faq6qa9kvf08imyy3wrm3zii0yybrpq-kitty-0.10.1/lib/kitty/kittens/unicode_input/unicode_names.so
shrinking /nix/store/1faq6qa9kvf08imyy3wrm3zii0yybrpq-kitty-0.10.1/lib/kitty/kittens/diff/diff_speedup.so
shrinking /nix/store/1faq6qa9kvf08imyy3wrm3zii0yybrpq-kitty-0.10.1/lib/kitty/kitty/fast_data_types.so
shrinking /nix/store/1faq6qa9kvf08imyy3wrm3zii0yybrpq-kitty-0.10.1/lib/kitty/kitty/glfw-x11.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1faq6qa9kvf08imyy3wrm3zii0yybrpq-kitty-0.10.1/lib  /nix/store/1faq6qa9kvf08imyy3wrm3zii0yybrpq-kitty-0.10.1/bin
patching script interpreter paths in /nix/store/1faq6qa9kvf08imyy3wrm3zii0yybrpq-kitty-0.10.1
/nix/store/1faq6qa9kvf08imyy3wrm3zii0yybrpq-kitty-0.10.1/lib/kitty/kitty/launcher/kitty: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/1faq6qa9kvf08imyy3wrm3zii0yybrpq-kitty-0.10.1...
/nix/store/1faq6qa9kvf08imyy3wrm3zii0yybrpq-kitty-0.10.1
```
