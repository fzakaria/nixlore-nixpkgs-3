From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sway: 1.2 -> 1.4, wlroots: 0.8.1 -> 0.10.0
Date: Sun, 26 Jan 2020 02:08:20 +0000
Message-ID: <76787.c578461880@nixpkgs.nixlore.dev>
In-Reply-To: <76787@nixpkgs.nixlore.dev>
References: <76787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76787#issuecomment-578461880
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem as @Synthetica9:

> Now crashes with:
> 
> ```
> 2020-01-09 18:01:29 - [EGL] command: eglInitialize, error: 0x3001, message: "DRI2: failed to add configs"
> 2020-01-09 18:01:29 - [EGL] command: eglInitialize, error: 0x3001, message: "eglInitialize"
> 2020-01-09 18:01:29 - [render/egl.c:190] Failed to initialize EGL
> 2020-01-09 18:01:29 - [EGL] command: eglMakeCurrent, error: 0x3008, message: "Invalid display (nil)"
> 2020-01-09 18:01:29 - [render/wlr_renderer.c:221] Could not initialize EGL
> 2020-01-09 18:01:29 - [backend/drm/renderer.c:40] Failed to create EGL/WLR renderer
> 2020-01-09 18:01:29 - [backend/drm/backend.c:203] Failed to initialize renderer
> 2020-01-09 18:01:29 - [backend/backend.c:198] Failed to open DRM device 9
> 2020-01-09 18:01:29 - [backend/backend.c:343] Failed to open any DRM device
> 2020-01-09 18:01:29 - [sway/server.c:47] Unable to create backend
> ```
> 
> For both 1.3-rc1 and 1.3-rc2. 1.2 works fine.


How can I upgrade mesa? (I try to keep everything related to `nixos-unstable` using `nix-env`)
