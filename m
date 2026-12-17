From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_26: 26.15.0 -> 26.15.1
Date: Thu, 17 Dec 2026 19:47:45 +0000
Message-ID: <603772.c7818652970@nixpkgs.nixlore.dev>
In-Reply-To: <603772@nixpkgs.nixlore.dev>
References: <603772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603772#issuecomment-7818652970
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603772`
Commit: `611f667e3964bf6fb3bd7f1e7e92051155cbb303`

---
### `aarch64-darwin`

  ❌ 65 packages failed to build:

- antares
- corteza
- draupnir
- chiri
- aporetic
- ffmpeg-full (ffmpeg_9-full)
- galene-stt
- ffmpeg_8-full
- grok-cli
- iosevka
- iosevka-comfy.comfy
- iosevka-comfy.comfy-duo
- iosevka-comfy.comfy-fixed
- iosevka-comfy.comfy-motion
- iosevka-comfy.comfy-motion-duo
- iosevka-comfy.comfy-motion-fixed
- iosevka-comfy.comfy-wide
- iosevka-comfy.comfy-wide-duo
- iosevka-comfy.comfy-wide-fixed
- iosevka-comfy.comfy-wide-motion
- iosevka-comfy.comfy-wide-motion-duo
- iosevka-comfy.comfy-wide-motion-fixed
- llama-cpp
- llama-cpp-vulkan
- ghostfolio
- cleanuparr
- nodejs-slim_26 (nodejs-slim_latest)
- nodejs_26 (nodejs_latest)
- papra
- paseo
- paseo-desktop
- paseo-hub
- auto-editor
- manim
- porn-vault
- git-sim
- prisma_7
- printrun
- podman-desktop
- manim-slides
- python313Packages.moderngl-window
- python313Packages.pyglet
- python313Packages.pytmx
- python314Packages.manim
- python314Packages.manimgl
- python314Packages.moderngl-window
- python314Packages.pyglet
- python314Packages.pytmx
- ramalama
- python313Packages.manim
- restream
- rsshub
- shopify-cli
- plamo-translate
- python313Packages.manimgl
- t3code
- twenty
- renovate
- vtsls
- whisper-cpp
- whisper-cpp-vulkan
- vicinae
- szurubooru.server
- tone
- python313Packages.gdsfactory

---

nodejs-slim_26
<pre>  ---
  duration_ms: 81.83200
  ...
ok 7367 known_issues/test-url-parse-conformance
  ---
  duration_ms: 114.51300
  ...
ok 7368 known_issues/test-vm-function-declaration-uses-define
  ---
  duration_ms: 94.87700
  ...
ok 7369 known_issues/test-vm-timeout-escape-nexttick
  ---
  duration_ms: 693.78700
  ...

Failed tests:
out/Release/node /nix/var/nix/builds/nix-31694-1734737895/node-v26.15.1/test/parallel/test-inspector-ip-detection.js
out/Release/node /nix/var/nix/builds/nix-31694-1734737895/node-v26.15.1/test/parallel/test-dgram-udp6-link-local-address.js
make: *** [Makefile:654: test-ci-js] Error 1</pre>
