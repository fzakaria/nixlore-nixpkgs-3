From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeromq: 4.2.3 -> 4.2.5
Date: Mon, 23 Jul 2018 20:15:49 +0000
Message-ID: <44027.c407186460@nixpkgs.nixlore.dev>
In-Reply-To: <44027@nixpkgs.nixlore.dev>
References: <44027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44027#issuecomment-407186460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44027&attempt_id=446efafa-293a-4545-8a50-944a35a18a17)

Attempted: zeromq

Partial log (click to expand)
```
shrinking /nix/store/g5ci4l58996fvvppxwwhkn6zqhgiqsss-zeromq-4.2.5/bin/remote_thr
shrinking /nix/store/g5ci4l58996fvvppxwwhkn6zqhgiqsss-zeromq-4.2.5/bin/local_thr
shrinking /nix/store/g5ci4l58996fvvppxwwhkn6zqhgiqsss-zeromq-4.2.5/bin/remote_lat
shrinking /nix/store/g5ci4l58996fvvppxwwhkn6zqhgiqsss-zeromq-4.2.5/bin/local_lat
shrinking /nix/store/g5ci4l58996fvvppxwwhkn6zqhgiqsss-zeromq-4.2.5/lib/libzmq.so.5.1.5
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g5ci4l58996fvvppxwwhkn6zqhgiqsss-zeromq-4.2.5/lib  /nix/store/g5ci4l58996fvvppxwwhkn6zqhgiqsss-zeromq-4.2.5/bin
patching script interpreter paths in /nix/store/g5ci4l58996fvvppxwwhkn6zqhgiqsss-zeromq-4.2.5
checking for references to /build in /nix/store/g5ci4l58996fvvppxwwhkn6zqhgiqsss-zeromq-4.2.5...
/nix/store/g5ci4l58996fvvppxwwhkn6zqhgiqsss-zeromq-4.2.5
```
