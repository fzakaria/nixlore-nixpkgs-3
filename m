From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmsxx, kmscube: 2017-10-10 -> 2018-09-10, 2017-03-19 -> 2018-06-17
Date: Sat, 15 Sep 2018 02:28:54 +0000
Message-ID: <46681.c421524401@nixpkgs.nixlore.dev>
In-Reply-To: <46681@nixpkgs.nixlore.dev>
References: <46681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46681#issuecomment-421524401
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46681&attempt_id=91872ced-39ed-45a1-b9d4-84e64f9b480e)

Attempted: kmscube, kmsxx

Partial log (click to expand)
```
shrinking /nix/store/6gqlnbkw16i2l72dnn0nn8dpwskrbza3-kmsxx-2018-09-10/bin/fbtest
shrinking /nix/store/6gqlnbkw16i2l72dnn0nn8dpwskrbza3-kmsxx-2018-09-10/bin/kmsprint
shrinking /nix/store/6gqlnbkw16i2l72dnn0nn8dpwskrbza3-kmsxx-2018-09-10/bin/kmstest
shrinking /nix/store/6gqlnbkw16i2l72dnn0nn8dpwskrbza3-kmsxx-2018-09-10/lib/python2.7/site-packages/pykms/pykms.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6gqlnbkw16i2l72dnn0nn8dpwskrbza3-kmsxx-2018-09-10/lib  /nix/store/6gqlnbkw16i2l72dnn0nn8dpwskrbza3-kmsxx-2018-09-10/bin
patching script interpreter paths in /nix/store/6gqlnbkw16i2l72dnn0nn8dpwskrbza3-kmsxx-2018-09-10
checking for references to /build in /nix/store/6gqlnbkw16i2l72dnn0nn8dpwskrbza3-kmsxx-2018-09-10...
/nix/store/h36jkkcp5mq24bzrfagz8a2kj30iv9s8-kmscube-2018-06-17
/nix/store/6gqlnbkw16i2l72dnn0nn8dpwskrbza3-kmsxx-2018-09-10
```
