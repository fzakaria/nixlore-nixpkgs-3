From: "9bingyin" <9bingyin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] bun: build from source
Date: Sat, 22 Aug 2026 14:19:59 +0000
Message-ID: <555390.c5380870355@nixpkgs.nixlore.dev>
In-Reply-To: <555390@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390#issuecomment-5380870355
X-GitHub-Login: 9bingyin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260822141959.ZbIEYgzw5e5tw6eePW0ZBYGhIYXmGm4bAXjpFxncEMA@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 555390 --additional-package bun-unwrapped --additional-package bun`
Commit: `9f26364a7cbb6289512d9b00d899266b04dec2b5`

---
### `aarch64-darwin`

  :x: 7 packages failed to build:

- cyberstrike
- filen-cli
- gitlab-duo
- hunk
- kilo
- mystmd
- opencode

  :white_check_mark: 24 packages built:

- beam27Packages.livebook
- beamMinimal27Packages.livebook
- livebook (beamMinimal28Packages.livebook)
- beamMinimal29Packages.livebook
- bun
- bun-unwrapped
- context-mode
- duplicati
- ghui
- gitlab-ci-local
- beam29Packages.livebook
- atuin-desktop
- gleam
- iloader
- gowebly
- kulala-core
- jxscout
- models-dev
- beam28Packages.livebook
- opencode-desktop
- swagger-typescript-api
- kulala-fmt
- handy
- vimPlugins.kulala-nvim

---

Error logs: `aarch64-darwin`

cyberstrike
<pre>    &quot;rekram1-node&quot;,
    &quot;thdxr&quot;,
    &quot;kommander&quot;,
    &quot;jayair&quot;,
    &quot;fwang&quot;,
    &quot;adamdotdevin&quot;,
    &quot;iamdavidhill&quot;,
    &quot;cyberstrike-agent[bot]&quot;,
    &quot;R44VC0RP&quot;
  ]
}
Generated models-snapshot.ts
Loaded 22 migrations
building cyberstrike-darwin-arm64
11227 | var module = await import(`@opentui/core-${process.platform}-${process.arch}/index.ts`);
                                  ^
error: Could not resolve: &quot;@opentui/core-darwin-arm64/index.ts&quot;. Maybe you need to &quot;bun install&quot;?
    at /nix/var/nix/b/73hqirdyjcwiqpbd4gzbizrx5a/source/node_modules/.bun/@opentui+core@0.1.88+8e67d58793ed4a15/node_modules/@opentui/core/index-nkrr8a4c.js:11227:27

Bun v1.4.0 (macOS arm64)</pre>

gitlab-duo
<pre>packages/webview_duo_chat_classic/node_modules/vite/node_modules/esbuild/node_modules/@esbuild/android-arm/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/ns9a9c245s35mxq4arv4pyf3jvb2dh0i-nodejs-22.23.2/bin/node&quot;
packages/webview_duo_chat_classic/node_modules/vite/node_modules/esbuild/node_modules/@esbuild/android-x64/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/ns9a9c245s35mxq4arv4pyf3jvb2dh0i-nodejs-22.23.2/bin/node&quot;
packages/webview_theming/node_modules/@gitlab/ui/bin/migrate_custom_utils_to_tw.bundled.mjs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/ns9a9c245s35mxq4arv4pyf3jvb2dh0i-nodejs-22.23.2/bin/node&quot;
packages/webview_vuln_details/node_modules/vite/bin/vite.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/ns9a9c245s35mxq4arv4pyf3jvb2dh0i-nodejs-22.23.2/bin/node&quot;
packages/webview_vuln_details/node_modules/vite/node_modules/rollup/dist/bin/rollup: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/ns9a9c245s35mxq4arv4pyf3jvb2dh0i-nodejs-22.23.2/bin/node&quot;
packages/webview_vuln_details/node_modules/vite/node_modules/esbuild/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/ns9a9c245s35mxq4arv4pyf3jvb2dh0i-nodejs-22.23.2/bin/node&quot;
packages/webview_vuln_details/node_modules/vite/node_modules/esbuild/node_modules/@esbuild/android-arm/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/ns9a9c245s35mxq4arv4pyf3jvb2dh0i-nodejs-22.23.2/bin/node&quot;
packages/webview_vuln_details/node_modules/vite/node_modules/esbuild/node_modules/@esbuild/android-x64/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/ns9a9c245s35mxq4arv4pyf3jvb2dh0i-nodejs-22.23.2/bin/node&quot;
packages/webview_vuln_details/node_modules/@gitlab/ui/bin/migrate_custom_utils_to_tw.bundled.mjs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/ns9a9c245s35mxq4arv4pyf3jvb2dh0i-nodejs-22.23.2/bin/node&quot;
packages/webview/node_modules/prettier/bin/prettier.cjs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/ns9a9c245s35mxq4arv4pyf3jvb2dh0i-nodejs-22.23.2/bin/node&quot;
packages/webview/node_modules/vite/bin/vite.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/ns9a9c245s35mxq4arv4pyf3jvb2dh0i-nodejs-22.23.2/bin/node&quot;
packages/webview/node_modules/vite/node_modules/rollup/dist/bin/rollup: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/ns9a9c245s35mxq4arv4pyf3jvb2dh0i-nodejs-22.23.2/bin/node&quot;
packages/webview/node_modules/uuid/dist-node/bin/uuid: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/ns9a9c245s35mxq4arv4pyf3jvb2dh0i-nodejs-22.23.2/bin/node&quot;
configurePhase completed in 1 minutes 31 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
 [354ms]  minify  -13.56 MB (estimate)
 [322ms]  bundle  3665 modules
Error writing standalone module graph: OverlappingSegments
failed to write compiled executable packages/cli/bin/duo</pre>

hunk
<pre>structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/naw12w40pwkfr50s8iq6rz9ka9h9f80q-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
 [154ms]  bundle  781 modules
Error writing standalone module graph: OverlappingSegments
failed to write compiled executable hunk</pre>

kilo
<pre>dist/assets/KaTeX_AMS-Regular-DMm9YOAa.woff                  33.52 kB
dist/assets/KaTeX_Main-Italic-3WenGoN9.ttf                   33.58 kB
dist/assets/KaTeX_Main-Bold-waoOVXN0.ttf                     51.34 kB
dist/assets/KaTeX_Main-Regular-ypZvNtVU.ttf                  53.58 kB
dist/assets/KaTeX_AMS-Regular-DRggAlZN.ttf                   63.63 kB
dist/assets/sprite-C8vjp2f0.svg                             357.81 kB │ gzip: 142.36 kB
dist/assets/index-DELi0OA9.css                              363.78 kB │ gzip:  60.77 kB
dist/assets/__vite-browser-external-2447137e-BIHI7g3E.js      0.03 kB │ gzip:   0.05 kB
dist/assets/index-fpu2GCxY.js                             1,526.24 kB │ gzip: 379.07 kB

(!) Some chunks are larger than 500 kB after minification. Consider:
- Using dynamic import() to code-split the application
- Use build.rollupOptions.output.manualChunks to improve chunking: https://rollupjs.org/configuration-options/#output-manualchunks
- Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.
✓ built in 3.39s
building @kilocode/cli-darwin-arm64
Error writing standalone module graph: OverlappingSegments
error: failed to write compiled executable kilo

Bun v1.4.0 (macOS arm64)</pre>

mystmd
<pre>myst-cli-utils:build: $ npm-run-all -l clean -p build:esm
myst-spec:build: $ rimraf index.js dist
myst-migrate:build: [clean] $ rimraf dist
markdown-it-myst:build: [clean] $ rimraf dist
markdown-it-myst:build: [clean] /nix/store/szpwxfkbnw35ayiav64w8vxipsf6viwl-bash-5.3p15/bin/bash: line 1: rimraf: command not found
markdown-it-myst:build: [clean] error: script &quot;clean&quot; exited with code 127
markdown-it-myst:build: ERROR: &quot;clean&quot; exited with 127.
markdown-it-myst:build: error: script &quot;build&quot; exited with code 1
markdown-it-myst:build: ERROR: command finished with error: command (/nix/var/nix/b/1i4w4c8qj4v0ga1fbpgjb21fj8/source/packages/markdown-it-myst) /nix/store/w48qs7c4p1k9xpdpfzd1nx123a3pwffi-bun-1.4.0/bin/bun run build exited (1)
markdown-it-myst#build: command (/nix/var/nix/b/1i4w4c8qj4v0ga1fbpgjb21fj8/source/packages/markdown-it-myst) /nix/store/w48qs7c4p1k9xpdpfzd1nx123a3pwffi-bun-1.4.0/bin/bun run build exited (1)

 Tasks:    0 successful, 6 total
Cached:    0 cached, 6 total
  Time:    1.878s
Failed:    markdown-it-myst#build

    ...Finishing writing to cache...
&gt;   ...Finishing writing to cache...
 ERROR  run failed: command  exited (1)
error: script &quot;build&quot; exited with code 1</pre>

opencode
<pre>dist/assets/objective-cpp-CLxacb5B.js                       172.02 kB │ gzip:  30.78 kB │ map:    218.56 kB
dist/assets/javascript-wDzz0qaB.js                          174.88 kB │ gzip:  16.64 kB │ map:    236.09 kB
dist/assets/tsx-COt5Ahok.js                                 175.58 kB │ gzip:  16.63 kB │ map:    236.76 kB
dist/assets/jsx-g9-lgVsj.js                                 177.83 kB │ gzip:  16.75 kB │ map:    239.01 kB
dist/assets/typescript-BPQ3VLAy.js                          181.13 kB │ gzip:  16.15 kB │ map:    244.43 kB
dist/assets/angular-ts-DtEQuh-b.js                          183.86 kB │ gzip:  16.73 kB │ map:    249.41 kB
dist/assets/vue-vine-BoDAl6tE.js                            190.10 kB │ gzip:  18.08 kB │ map:    255.17 kB
dist/assets/dialog-select-directory-v2-3LcDceah.js          258.48 kB │ gzip:  74.26 kB │ map:    804.71 kB
dist/assets/wolfram-lXgVvXCa.js                             262.44 kB │ gzip:  77.10 kB │ map:    279.68 kB
dist/assets/wasm-CG6Dc4jp.js                                622.38 kB │ gzip: 231.20 kB │ map:    622.93 kB
dist/assets/cpp-UfJy6YNI.js                                 626.12 kB │ gzip:  44.93 kB │ map:    816.15 kB
dist/assets/emacs-lisp-CXvaQtF9.js                          779.93 kB │ gzip: 196.58 kB │ map:    789.87 kB
dist/assets/ghostty-web-Btj2Apms.js                       1,381.53 kB │ gzip: 426.02 kB │ map:  1,527.16 kB
dist/assets/index-BnMXi9CC.js                             2,739.07 kB │ gzip: 813.47 kB │ map: 11,561.84 kB
✓ built in 19.20s
building opencode-darwin-arm64
Error writing standalone module graph: OverlappingSegments
error: failed to write compiled executable opencode

Bun v1.4.0 (macOS arm64)</pre>
