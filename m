From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rage: revert to using default patched pkg-config
Date: Fri, 21 Sep 2018 13:38:58 +0000
Message-ID: <47125.c423533963@nixpkgs.nixlore.dev>
In-Reply-To: <47125@nixpkgs.nixlore.dev>
References: <47125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47125#issuecomment-423533963
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47125&attempt_id=5656070c-00fd-4f81-8f4f-8fb1ed4c7d7d)

Attempted: enlightenment.rage

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/9zc6daab9c5fbcmvcn4hkb8ary9wrajx-rage-0.3.0/bin/rage
shrinking RPATHs of ELF executables and libraries in /nix/store/9zc6daab9c5fbcmvcn4hkb8ary9wrajx-rage-0.3.0
shrinking /nix/store/9zc6daab9c5fbcmvcn4hkb8ary9wrajx-rage-0.3.0/lib/rage/utils/rage_thumb
shrinking /nix/store/9zc6daab9c5fbcmvcn4hkb8ary9wrajx-rage-0.3.0/bin/.rage-wrapped
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9zc6daab9c5fbcmvcn4hkb8ary9wrajx-rage-0.3.0/lib  /nix/store/9zc6daab9c5fbcmvcn4hkb8ary9wrajx-rage-0.3.0/bin
patching script interpreter paths in /nix/store/9zc6daab9c5fbcmvcn4hkb8ary9wrajx-rage-0.3.0
checking for references to /build in /nix/store/9zc6daab9c5fbcmvcn4hkb8ary9wrajx-rage-0.3.0...
/nix/store/9zc6daab9c5fbcmvcn4hkb8ary9wrajx-rage-0.3.0
```
