From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cddlib: 0.94h -> 0.94i, add cdd_both_reps binary
Date: Sun, 29 Apr 2018 21:49:12 +0000
Message-ID: <39408.c385284658@nixpkgs.nixlore.dev>
In-Reply-To: <39408@nixpkgs.nixlore.dev>
References: <39408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39408#issuecomment-385284658
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39408&attempt_id=f1814f94-f81c-498c-9f9c-afde3cec966c)

Attempted: cddlib, pynac, gfan, singular

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/896qx9kb8bwxyn3jsnlyv23ylgng16ic-pynac-0.7.19
shrinking /nix/store/896qx9kb8bwxyn3jsnlyv23ylgng16ic-pynac-0.7.19/lib/libpynac.so.17.1.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/896qx9kb8bwxyn3jsnlyv23ylgng16ic-pynac-0.7.19/lib
patching script interpreter paths in /nix/store/896qx9kb8bwxyn3jsnlyv23ylgng16ic-pynac-0.7.19
checking for references to /build in /nix/store/896qx9kb8bwxyn3jsnlyv23ylgng16ic-pynac-0.7.19...
/nix/store/fi6dqlsxv9bmhndnh539lfvh9xcwikci-cddlib-0.94i
/nix/store/896qx9kb8bwxyn3jsnlyv23ylgng16ic-pynac-0.7.19
/nix/store/r06dhla8kv6gayjf0m66npc0izip36mb-gfan-0.6.2
/nix/store/blyyv53dwqnn6j44rwg62x8d4025v4fs-singular-4.1.1p1
```
