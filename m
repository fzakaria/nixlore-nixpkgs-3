From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] treewide: enable `doInstallCheck` for programs that declare a `versionCheckHook`
Date: Sun, 27 Dec 2026 05:05:49 +0000
Message-ID: <601965.c8112489712@nixpkgs.nixlore.dev>
In-Reply-To: <601965@nixpkgs.nixlore.dev>
References: <601965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601965#issuecomment-8112489712
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 2e3d77c2496c65d81aafbd2690a41c1da2ad66f4 → dc1fce5f8c1ba653577cc31fc2cebb50f5ef262f
```sh
npb -p av1an-unwrapped -p ccache -p cert-x-gen -p cliamp -p clifm -p doxx -p droast -p famly-fetch -p github-copilot-cli -p go-mockery_2 -p gocatcli -p hx-lsp -p mamba-cpp -p md-lsp -p mdserve -p netbird -p nftrace -p nh -p nushell -p reef -p shuffledns -p stardust-xr-non-spatial-input -p swaylock-plugin -p tdf -p trzsz-ssh -p tuxedo-rs -p udpspeeder -p undercut-f1 -p xdcc-cli -p yetris -p yuhaiin -p zint-qt -s aarch64-linux --base 2e3d77c2496c65d81aafbd2690a41c1da2ad66f4 --head dc1fce5f8c1ba653577cc31fc2cebb50f5ef262f
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

✅ → ❌ · 2 packages
- `go-mockery_2`
- `shuffledns`

❌ → ❌ · 1 package
- `nushell.tests.pluginCompat`

🚫 → 🚫 · 5 packages
- `av1an-unwrapped`
- `cliamp`
- `netbird.tests.netbird-ui`
- `netbird.tests.nixos`
- `undercut-f1`

✅ → ✅ · 34 packages
- `ccache`
- `cert-x-gen`
- `clifm`
- `doxx`
- `droast`
- `famly-fetch`
- `github-copilot-cli`
- `gocatcli`
- `hx-lsp`
- `mamba-cpp`
- `md-lsp`
- `mdserve`
- `netbird.tests.netbird-management`
- `netbird.tests.netbird-proxy`
- `netbird.tests.netbird-relay`
- `netbird.tests.netbird-signal`
- `netbird.tests.netbird-upload`
- `netbird`
- `nftrace`
- `nh`
- `nushell.tests.withPlugins`
- `nushell`
- `reef`
- `stardust-xr-non-spatial-input`
- `swaylock-plugin`
- `tdf`
- `trzsz-ssh`
- `tuxedo-rs`
- `udpspeeder`
- `xdcc-cli`
- `yetris`
- `yuhaiin`
- `zint-qt.tests.cmake-config`
- `zint-qt`
