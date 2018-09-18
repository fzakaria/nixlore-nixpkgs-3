From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efl: 1.21.0 -> 1.21.1
Date: Tue, 18 Sep 2018 01:29:54 +0000
Message-ID: <46815.c422223448@nixpkgs.nixlore.dev>
In-Reply-To: <46815@nixpkgs.nixlore.dev>
References: <46815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46815#issuecomment-422223448
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46815&attempt_id=6abf812f-1c4a-4979-9c1f-d72693fc8b3c)

Attempted: enlightenment.efl, enlightenment.enlightenment, enlightenment.terminology

Partial log (click to expand)
```
shrinking /nix/store/523vj3ljkh9m913z8nckr6ikh2y3yc7b-terminology-1.2.1/bin/tycat
shrinking /nix/store/523vj3ljkh9m913z8nckr6ikh2y3yc7b-terminology-1.2.1/bin/tyalpha
gzipping man pages under /nix/store/523vj3ljkh9m913z8nckr6ikh2y3yc7b-terminology-1.2.1/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/523vj3ljkh9m913z8nckr6ikh2y3yc7b-terminology-1.2.1/bin
patching script interpreter paths in /nix/store/523vj3ljkh9m913z8nckr6ikh2y3yc7b-terminology-1.2.1
checking for references to /build in /nix/store/523vj3ljkh9m913z8nckr6ikh2y3yc7b-terminology-1.2.1...
/nix/store/n1kczwa3vzfnn013r5644figapx74xxz-efl-1.21.1
/nix/store/lcin62a066vz93jn8ac9vj9qnjl2cdhy-enlightenment-0.22.4
/nix/store/523vj3ljkh9m913z8nckr6ikh2y3yc7b-terminology-1.2.1
```
