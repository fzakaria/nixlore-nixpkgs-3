From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Let folks try xi-editor (`xi-core`) and various front-ends.
Date: Tue, 16 Oct 2018 23:10:06 +0000
Message-ID: <48593.c430432723@nixpkgs.nixlore.dev>
In-Reply-To: <48593@nixpkgs.nixlore.dev>
References: <48593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48593#issuecomment-430432723
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48593&attempt_id=6cd80cc4-0825-4780-9814-1df87e86bb7d)

Attempted: kod, xi-gtk

Partial log (click to expand)
```
For more information about this error, try `rustc --explain E0658`.
error: Could not compile `xi-rope`.
warning: build failed, waiting for other jobs to finish...
error: build failed
builder for '/nix/store/rb94sjl08dq031qp08a7r7hy81b6655x-xi-core-2018-10-16.drv' failed with exit code 101
cannot build derivation '/nix/store/0qci66rgb2800gs3y6lah8i940v5mxsa-wrapXiFrontend.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hh8lzl3740gkr1nlk87bldyidg6iypsz-wrapXiFrontend-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y58fkc4fg1sybd2qr5m09m4s677vq7jn-kod-unstable-2018-10-16.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kpk6v2ngcnmw9arrqd1ycn3gy3fw3yvx-xi-gtk-2018-07-30.drv': 1 dependencies couldn't be built
error: build of '/nix/store/kpk6v2ngcnmw9arrqd1ycn3gy3fw3yvx-xi-gtk-2018-07-30.drv', '/nix/store/y58fkc4fg1sybd2qr5m09m4s677vq7jn-kod-unstable-2018-10-16.drv' failed
```
