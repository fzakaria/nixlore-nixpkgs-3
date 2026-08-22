From: "9bingyin" <9bingyin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] bun: build from source
Date: Sat, 22 Aug 2026 13:05:12 +0000
Message-ID: <555390.c5380564292@nixpkgs.nixlore.dev>
In-Reply-To: <555390@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390#issuecomment-5380564292
X-GitHub-Login: 9bingyin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260822130512.lMJgkQiGyrmoynZHUO1xjDoe7mNC9DbncFgPjl3S6cY@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 555390`
Commit: `9f26364a7cbb6289512d9b00d899266b04dec2b5`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- kilo

  :white_check_mark: 37 packages built:

- atuin-desktop
- beam27Packages.livebook
- beam28Packages.livebook
- beam29Packages.livebook
- beamMinimal27Packages.livebook
- livebook (beamMinimal28Packages.livebook)
- beamMinimal29Packages.livebook
- bun-unwrapped
- context-mode
- balatro-mod-manager
- cyberstrike
- anytype
- equibop
- filen-cli
- ghui
- gitlab-ci-local
- gitlab-duo
- duplicati
- goofcord
- gowebly
- gleam
- home-assistant-custom-lovelace-modules.navbar-card
- hunk
- iloader
- jxscout
- kulala-core
- kulala-fmt
- models-dev
- mystmd
- opencode
- opencode-desktop
- surrealist
- swagger-typescript-api
- handy
- windmill
- vimPlugins.kulala-nvim
- convertx

---

kilo
<pre>    &quot;Sureshkumars&quot;
  ]
}
Loaded 18 migrations
Prepared models snapshot from /nix/store/bgl2mxy2m9bh19k3lrmf1pnzgsjpbc23-models-dev-sdk-v0.0.5-unstable-2026-08-13/dist/_api.json (184 providers, 6293 models)
building Kilo Console
$ vite build
/nix/store/byi2zpy2bgcf3dr6y0l8m50rmjj8z7q1-bash-5.3p15/bin/bash: /build/source/packages/kilo-console/node_modules/.bin/vite: /usr/bin/env: bad interpreter: No such file or directory
error: script &quot;build&quot; exited with code 126
88 |     stdout: &quot;inherit&quot;,
89 |     stderr: &quot;inherit&quot;,
90 |     windowsHide: true,
91 |   })
92 |   const code = await proc.exited
93 |   if (code !== 0) throw new Error(`Kilo Console build failed with exit code ${code}`)
                                 ^
error: Kilo Console build failed with exit code 126
      at buildKiloConsole (/build/source/packages/opencode/script/build.ts:93:29)

Bun v1.4.0 (Linux x64)</pre>
