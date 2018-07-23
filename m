From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeromq: 4.2.3 -> 4.2.5
Date: Mon, 23 Jul 2018 20:14:47 +0000
Message-ID: <44027.c407186186@nixpkgs.nixlore.dev>
In-Reply-To: <44027@nixpkgs.nixlore.dev>
References: <44027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44027#issuecomment-407186186
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44027&attempt_id=16f37e3e-ca59-49d4-98ea-09e806d442bc)

Attempted: zeromq

Partial log (click to expand)
```
shrinking /nix/store/avd2bb3m6a7wx33qglqrkjpnbw50xjly-zeromq-4.2.5/bin/remote_thr
shrinking /nix/store/avd2bb3m6a7wx33qglqrkjpnbw50xjly-zeromq-4.2.5/bin/local_thr
shrinking /nix/store/avd2bb3m6a7wx33qglqrkjpnbw50xjly-zeromq-4.2.5/bin/inproc_thr
shrinking /nix/store/avd2bb3m6a7wx33qglqrkjpnbw50xjly-zeromq-4.2.5/bin/local_lat
shrinking /nix/store/avd2bb3m6a7wx33qglqrkjpnbw50xjly-zeromq-4.2.5/lib/libzmq.so.5.1.5
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/avd2bb3m6a7wx33qglqrkjpnbw50xjly-zeromq-4.2.5/lib  /nix/store/avd2bb3m6a7wx33qglqrkjpnbw50xjly-zeromq-4.2.5/bin
patching script interpreter paths in /nix/store/avd2bb3m6a7wx33qglqrkjpnbw50xjly-zeromq-4.2.5
checking for references to /build in /nix/store/avd2bb3m6a7wx33qglqrkjpnbw50xjly-zeromq-4.2.5...
/nix/store/avd2bb3m6a7wx33qglqrkjpnbw50xjly-zeromq-4.2.5
```
