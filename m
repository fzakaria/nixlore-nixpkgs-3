From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkd: dontStrip as a workaround for binutils strip problem
Date: Wed, 30 May 2018 07:37:43 +0000
Message-ID: <41226.c393061246@nixpkgs.nixlore.dev>
In-Reply-To: <41226@nixpkgs.nixlore.dev>
References: <41226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41226#issuecomment-393061246
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41226&attempt_id=12e3ca9b-9013-4043-afee-f4ca39f0ce21)

Attempted: gtkd

Partial log (click to expand)
```
test [rustdoc] rustdoc/issue-45584.rs ... ok
test [rustdoc] rustdoc/issue-40936.rs ... ok
building of '/nix/store/qid9x39v9c27ry7fwd0v2mcvwjmyy8zl-rustc-1.25.0.drv' timed out after 4000 seconds
cannot build derivation '/nix/store/gl8h6w8g89dibzr9q7aaa2bcbfmzfgd2-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/davhaijcm5jpa31hjqpkvbnrrlacj0a1-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/fhmq35caykx5ff62aclljhpp80a3hqyr-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/brjlnqjf6csnvabf4hjzw5dww9dg9nm6-adwaita-icon-theme-3.28.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3biq97bcckf2wzlyjryxjqf3yzgdckc0-libpeas-1.22.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m4a3x644p67nrd7s3k0gxm4adwk4q5h8-gtkd-3.6.5.drv': 2 dependencies couldn't be built
error: build of '/nix/store/m4a3x644p67nrd7s3k0gxm4adwk4q5h8-gtkd-3.6.5.drv' failed
```
