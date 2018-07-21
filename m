From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pari: 2.9.5 -> 2.11.0
Date: Sat, 21 Jul 2018 21:55:07 +0000
Message-ID: <43924.c406825748@nixpkgs.nixlore.dev>
In-Reply-To: <43924@nixpkgs.nixlore.dev>
References: <43924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43924#issuecomment-406825748
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43924&attempt_id=d5231c60-199f-4360-b9a1-a73bd2dc15aa)

Attempted: pari

Partial log (click to expand)
```
shrinking /nix/store/vv1gb9ldgyd6vsfgsw1hhdksqhia58sd-pari-2.11.0/lib/libpari-gmp-tls.so.2.11.0
shrinking /nix/store/vv1gb9ldgyd6vsfgsw1hhdksqhia58sd-pari-2.11.0/bin/gp-2.11
gzipping man pages under /nix/store/vv1gb9ldgyd6vsfgsw1hhdksqhia58sd-pari-2.11.0/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vv1gb9ldgyd6vsfgsw1hhdksqhia58sd-pari-2.11.0/lib  /nix/store/vv1gb9ldgyd6vsfgsw1hhdksqhia58sd-pari-2.11.0/bin
patching script interpreter paths in /nix/store/vv1gb9ldgyd6vsfgsw1hhdksqhia58sd-pari-2.11.0
/nix/store/vv1gb9ldgyd6vsfgsw1hhdksqhia58sd-pari-2.11.0/share/pari/misc/xgp: interpreter directive changed from "/bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
/nix/store/vv1gb9ldgyd6vsfgsw1hhdksqhia58sd-pari-2.11.0/share/pari/misc/gpflog: interpreter directive changed from "/bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/vv1gb9ldgyd6vsfgsw1hhdksqhia58sd-pari-2.11.0...
/nix/store/vv1gb9ldgyd6vsfgsw1hhdksqhia58sd-pari-2.11.0
```
