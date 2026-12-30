From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paseo: 0.22.4 -> 0.23.2
Date: Wed, 30 Dec 2026 20:14:49 +0000
Message-ID: <609555.c8233362153@nixpkgs.nixlore.dev>
In-Reply-To: <609555@nixpkgs.nixlore.dev>
References: <609555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609555#issuecomment-8233362153
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 609555`
Commit: `266017085b779cfe49a34e50a3f5fef828c55ea1`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- paseo

  ✅ 1 package built:

- paseo-desktop

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- paseo

  ✅ 1 package built:

- paseo-desktop

---

paseo
<pre>Unexpected token (8:12)
trace warning: Failed to parse /build/source/packages/server/dist/server/terminal-worker/shell-integration/zsh/.zshenv as script:
Unexpected token (1:11)
trace warning: Failed to parse /build/source/packages/server/dist/server/terminal-worker/shell-integration/zsh/.zshenv as module:
Unexpected token (1:11)
trace warning: Failed to resolve dependency &quot;utf-8-validate&quot;:
Cannot find module &#x27;utf-8-validate&#x27; loaded from /build/source/node_modules/ws/lib/validation.js
trace warning: Failed to resolve dependency &quot;bufferutil&quot;:
Cannot find module &#x27;bufferutil&#x27; loaded from /build/source/node_modules/ws/lib/buffer-util.js
trace warning: Failed to parse /build/source/packages/server/dist/server/terminal/shell-integration/zsh/.zshenv as script:
Unexpected token (1:11)
trace warning: Failed to parse /build/source/packages/server/dist/server/terminal/shell-integration/zsh/.zshenv as module:
Unexpected token (1:11)
trace warning: Failed to resolve dependency &quot;pnpapi&quot;:
Cannot find module &#x27;pnpapi&#x27; loaded from /build/source/packages/server/node_modules/esbuild/lib/main.js
trace warning: Failed to parse /build/source/packages/server/node_modules/@esbuild/linux-x64/bin/esbuild as script:
Unexpected character &#x27;&#x27; (1:0)
trace warning: Failed to parse /build/source/packages/server/node_modules/@esbuild/linux-x64/bin/esbuild as module:
Unexpected character &#x27;&#x27; (1:0)
cp: cannot stat &#x27;packages/server/node_modules/node-pty/build/Release&#x27;: No such file or directory</pre>

---

paseo
<pre>Unexpected token (8:12)
trace warning: Failed to parse /nix/var/nix/builds/nix-39354-2192539358/source/packages/server/dist/server/terminal-worker/shell-integration/zsh/.zshenv as script:
Unexpected token (1:11)
trace warning: Failed to parse /nix/var/nix/builds/nix-39354-2192539358/source/packages/server/dist/server/terminal-worker/shell-integration/zsh/.zshenv as module:
Unexpected token (1:11)
trace warning: Failed to resolve dependency &quot;bufferutil&quot;:
Cannot find module &#x27;bufferutil&#x27; loaded from /nix/var/nix/builds/nix-39354-2192539358/source/node_modules/ws/lib/buffer-util.js
trace warning: Failed to resolve dependency &quot;utf-8-validate&quot;:
Cannot find module &#x27;utf-8-validate&#x27; loaded from /nix/var/nix/builds/nix-39354-2192539358/source/node_modules/ws/lib/validation.js
trace warning: Failed to parse /nix/var/nix/builds/nix-39354-2192539358/source/packages/server/dist/server/terminal/shell-integration/zsh/.zshenv as script:
Unexpected token (1:11)
trace warning: Failed to parse /nix/var/nix/builds/nix-39354-2192539358/source/packages/server/dist/server/terminal/shell-integration/zsh/.zshenv as module:
Unexpected token (1:11)
trace warning: Failed to resolve dependency &quot;pnpapi&quot;:
Cannot find module &#x27;pnpapi&#x27; loaded from /nix/var/nix/builds/nix-39354-2192539358/source/packages/server/node_modules/esbuild/lib/main.js
trace warning: Failed to parse /nix/var/nix/builds/nix-39354-2192539358/source/packages/server/node_modules/@esbuild/darwin-arm64/bin/esbuild as script:
Unexpected character &#x27;�&#x27; (1:0)
trace warning: Failed to parse /nix/var/nix/builds/nix-39354-2192539358/source/packages/server/node_modules/@esbuild/darwin-arm64/bin/esbuild as module:
Unexpected character &#x27;�&#x27; (1:0)
cp: cannot stat &#x27;packages/server/node_modules/node-pty/build/Release&#x27;: No such file or directory</pre>
