From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-protocols: 1.15 -> 1.16
Date: Sun, 19 Aug 2018 21:46:29 +0000
Message-ID: <45123.c414158235@nixpkgs.nixlore.dev>
In-Reply-To: <45123@nixpkgs.nixlore.dev>
References: <45123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45123#issuecomment-414158235
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45123&attempt_id=3ab31258-f56b-4d3f-a081-cba2a5a3e858)

Attempted: xwayland

Partial log (click to expand)
```
  CC       nv04_state_tex.lo
  CC       nv04_surface.lo
  CC       nv10_context.lo
  CC       nv10_render.lo
building of '/nix/store/7m66kp9nimi60lb8853cs31flwrfmfnj-mesa-noglu-18.1.5.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/jfag1d9q0rnnwnzpfb9cjqkh4mjgjhrl-libGL-1.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sg9r1jj68iw0achkn3qws24cgds4ffi2-epoxy-1.5.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yhw03pp6fsz1xvhc1zlz9h2zg6ba847c-glu-9.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/71bchfx6bkvdr6ppqg49fxjn9wfkvmnl-xwayland-1.19.6.drv': 4 dependencies couldn't be built
error: build of '/nix/store/71bchfx6bkvdr6ppqg49fxjn9wfkvmnl-xwayland-1.19.6.drv' failed
```
