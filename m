From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Let folks try xi-editor (`xi-core`) and various front-ends.
Date: Tue, 16 Oct 2018 23:06:58 +0000
Message-ID: <48593.c430431999@nixpkgs.nixlore.dev>
In-Reply-To: <48593@nixpkgs.nixlore.dev>
References: <48593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48593#issuecomment-430431999
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48593&attempt_id=75c1a23c-affb-492a-99fa-8961e4890251)

Attempted: kod, xi-gtk

Partial log (click to expand)
```

error: Could not compile `xi-core`.

To learn more, run the command again with --verbose.
builder for '/nix/store/ikx36i4ma061d936bk9ir4d7jg32k165-xi-core-2018-10-16.drv' failed with exit code 101
cannot build derivation '/nix/store/v3m158kkhp4fal4c5kb2505p0ygz99fr-wrapXiFrontend.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vrkdwqpd6k5mmkyi2ydpncrkf2iaqgdh-wrapXiFrontend-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dii32vzn0hnjilazmx4kw7mhy3iaq993-kod-unstable-2018-10-16.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bs9b8vqdcxgr578f2ibi9v735zvmybwx-xi-gtk-2018-07-30.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bs9b8vqdcxgr578f2ibi9v735zvmybwx-xi-gtk-2018-07-30.drv', '/nix/store/dii32vzn0hnjilazmx4kw7mhy3iaq993-kod-unstable-2018-10-16.drv' failed
```
