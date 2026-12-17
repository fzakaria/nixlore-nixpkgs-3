From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] models-dev: sdk-v0.0.5-unstable-2026-11-29 -> sdk-v0.0.5-unstable-2026-12-09
Date: Thu, 17 Dec 2026 12:47:00 +0000
Message-ID: <599746.c7806399652@nixpkgs.nixlore.dev>
In-Reply-To: <599746@nixpkgs.nixlore.dev>
References: <599746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599746#issuecomment-7806399652
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599746`
Commit: `c0374b7563cbb899297205487d834df704d5ce33`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- kilo

  ✅ 4 packages built:

- models-dev
- cyberstrike
- opencode
- opencode-desktop

---

kilo
<pre>    &quot;pandemicsyn&quot;,
    &quot;pedroheyerdahl&quot;,
    &quot;RSO&quot;,
    &quot;sbreitenother&quot;,
    &quot;St0rmz1&quot;,
    &quot;suhailkc2025&quot;
  ]
}
Loaded models.dev snapshot
26 | import { KiloSandboxNetwork } from &quot;./kilocode/kilo-sandbox-network&quot;
27 | import * as KiloSbom from &quot;./kilocode/sbom&quot;
28 | import * as KiloRelease from &quot;../../../script/kilocode/release&quot;
29 | import * as KiloBun from &quot;../../../script/kilocode/bun&quot;
30 | if (Bun.revision !== KiloBun.pin.revision) {
31 |   throw new Error(`Build the CLI with Bun ${KiloBun.pin.version} (${KiloBun.pin.revision}), not ${Bun.revision}`)
                 ^
error: Build the CLI with Bun 1.4.4 (38afee6c84fcf48c0edb2466aa4b27d287a59c30), not a7733435cf40429e3b35c36072769df2052b80f1
      at /build/source/packages/opencode/script/build.ts:31:13

Bun v1.4.5 (Linux x64)</pre>
