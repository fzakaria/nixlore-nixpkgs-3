From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] solc: enable shared libs
Date: Sat, 17 Feb 2018 10:19:55 +0000
Message-ID: <33937.c366431565@nixpkgs.nixlore.dev>
In-Reply-To: <33937@nixpkgs.nixlore.dev>
References: <33937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33937#issuecomment-366431565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33937&attempt_id=749b0a68-55f3-4e36-918a-1a02736ad27f)

Partial log (click to expand)
```
-- Installing: /nix/store/3kp1n9fz189xlmb0w0m9gpdraqbilzji-solc-0.4.19/lib/libsolidity.dylib
-- Installing: /nix/store/3kp1n9fz189xlmb0w0m9gpdraqbilzji-solc-0.4.19/bin/solc
-- Installing: /nix/store/3kp1n9fz189xlmb0w0m9gpdraqbilzji-solc-0.4.19/lib/liblll.dylib
-- Installing: /nix/store/3kp1n9fz189xlmb0w0m9gpdraqbilzji-solc-0.4.19/bin/lllc
post-installation fixup
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3kp1n9fz189xlmb0w0m9gpdraqbilzji-solc-0.4.19/lib  /nix/store/3kp1n9fz189xlmb0w0m9gpdraqbilzji-solc-0.4.19/bin
patching script interpreter paths in /nix/store/3kp1n9fz189xlmb0w0m9gpdraqbilzji-solc-0.4.19
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/qlq9vjf5mzplmqkj9r5vg5cl4vw0dbji-solc-0.4.19-dev
```
