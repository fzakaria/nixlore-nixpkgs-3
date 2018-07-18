From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: more include fixes
Date: Wed, 18 Jul 2018 23:06:10 +0000
Message-ID: <43760.c406101287@nixpkgs.nixlore.dev>
In-Reply-To: <43760@nixpkgs.nixlore.dev>
References: <43760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43760#issuecomment-406101287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43760&attempt_id=884c1ead-3931-4d29-9bce-0bbaddd4bd20)

Attempted: mesa_drivers

Partial log (click to expand)
```
  CC       nouveau_span.lo
  CC       nouveau_state.lo
  CC       nouveau_surface.lo
  CC       nouveau_texture.lo
  CC       nv04_context.lo
  CC       nv04_render.lo
  CC       nv04_state_fb.lo
  CC       nv04_state_frag.lo
building of '/nix/store/mkgvlja2if9sl1vk1dy5xr487va3yj5i-mesa-noglu-18.1.4.drv' timed out after 3600 seconds
error: build of '/nix/store/mkgvlja2if9sl1vk1dy5xr487va3yj5i-mesa-noglu-18.1.4.drv' failed
```
