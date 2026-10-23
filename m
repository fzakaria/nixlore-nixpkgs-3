From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: `finalAttrs` in `appimageTools`-based packages
Date: Fri, 23 Oct 2026 22:05:56 +0000
Message-ID: <578068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578068
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023220556._4Rz-vYlYekT-XuOzyIbBT6F4KnTwX5Nw4JKcHG9pyM@z>

After https://github.com/NixOS/nixpkgs/pull/498806, we can now use `finalAttrs.contents` instead of manually invoking `appimageTools.extract`. This brings us the usual `finalAttrs` benefits, as well as reducing boilerplate when the extracted AppImage is needed.

Specifially, this makes overriding `src` override the extracted AppImage contents that are often used in `extraInstallCommands`.

## Packages
(The creation of this list was assisted by GPT-6-Luna in Pi via the `openai-codex` provider)
(Excludes packages fixed in https://github.com/NixOS/nixpkgs/pull/578434)
- [x] `altair` — https://github.com/NixOS/nixpkgs/pull/579726
- [x] `ankama-launcher` — https://github.com/NixOS/nixpkgs/pull/579729
- [x] `apidog` — https://github.com/NixOS/nixpkgs/pull/579728
- [x] `beyond-all-reason` — https://github.com/NixOS/nixpkgs/pull/579723
- [x] `bloomrpc` — https://github.com/NixOS/nixpkgs/pull/579725
- [x] `buckets` — https://github.com/NixOS/nixpkgs/pull/580198
- [x] `buttercup-desktop` — https://github.com/NixOS/nixpkgs/pull/580199
- [x] `cables` — https://github.com/NixOS/nixpkgs/pull/580194
- [x] `caido-desktop` — https://github.com/NixOS/nixpkgs/pull/580195
- [x] `capacities` — https://github.com/NixOS/nixpkgs/pull/580197
- [x] `caprine-bin` — https://github.com/NixOS/nixpkgs/pull/590621
- [ ] `chatzone-desktop`
- [x] `cisco-packet-tracer_9` — https://github.com/NixOS/nixpkgs/pull/591343
- [x] `clash-nyanpasu` — https://github.com/NixOS/nixpkgs/pull/591338
- [ ] `clickup`
- [x] `clockify` — https://github.com/NixOS/nixpkgs/pull/590105
- [x] `cubelify` — https://github.com/NixOS/nixpkgs/pull/591337
- [ ] `cura-appimage`
- [ ] `dbgate`
- [x] `deskreen` — https://github.com/NixOS/nixpkgs/pull/591336
- [ ] `electron-mail`
- [ ] `freelens-bin`
- [ ] `ftb-app` — https://github.com/NixOS/nixpkgs/pull/599770
- [ ] `gdevelop`
- [ ] `golden-cheetah-bin`
- [x] `gsender` — https://github.com/NixOS/nixpkgs/pull/590073
- [x] `hamrs` — https://github.com/NixOS/nixpkgs/pull/580224
- [x] `hamrs-pro` — https://github.com/NixOS/nixpkgs/pull/580225
- [ ] `hamsket`
- [ ] `handheld-daemon-ui`
- [ ] `heynote`
- [x] `hifile` — https://github.com/NixOS/nixpkgs/pull/595420
- [ ] `hoppscotch`
- [x] `httpie-desktop` — https://github.com/NixOS/nixpkgs/pull/582282
- [ ] `hydralauncher`
- [ ] `insomnia`
- [ ] `jan`
- [ ] `jet-pilot` — https://github.com/NixOS/nixpkgs/pull/590597
- [x] `kchat` — https://github.com/NixOS/nixpkgs/pull/591334
- [ ] `keet`
- [x] `kirimoto` — https://github.com/NixOS/nixpkgs/pull/591330
- [x] `kmeet` — https://github.com/NixOS/nixpkgs/pull/591310
- [ ] `krunker`
- [x] `ledger-live-desktop` — https://github.com/NixOS/nixpkgs/pull/591306
- [x] `lens` — https://github.com/NixOS/nixpkgs/pull/590093
- [x] `lmstudio` — https://github.com/NixOS/nixpkgs/pull/589665
- [x] `lmstudio-bionic` — https://github.com/NixOS/nixpkgs/pull/590065
- [ ] `losslesscut-bin`
- [x] `lunar-client` — https://github.com/NixOS/nixpkgs/pull/590090
- [ ] `lunatask`
- [x] `mochi` — https://github.com/NixOS/nixpkgs/pull/591027
- [ ] `mqttx`
- [ ] `muffon`
- [ ] `mycrypto`
- [ ] `nosql-booster`
- [ ] `nosql-workbench`
- [x] `notable` — https://github.com/NixOS/nixpkgs/pull/590124
- [x] `notesnook` — https://github.com/NixOS/nixpkgs/pull/591024
- [ ] `p3x-onenote`
- [x] `parsify` — https://github.com/NixOS/nixpkgs/pull/591009
- [ ] `pinokio`
- [ ] `pureref`
- [ ] `qidi-slicer-bin`
- [ ] `qidi-studio`
- [ ] `quba`
- [x] `railway-wallet` — https://github.com/NixOS/nixpkgs/pull/591003
- [ ] `rambox` — https://github.com/NixOS/nixpkgs/pull/591001
- [ ] `redact`
- [ ] `saleae-logic-2`
- [ ] `simplex-chat-desktop`
- [ ] `snipaste`
- [ ] `sonixd`
- [ ] `sozi`
- [ ] `spinshare`
- [ ] `ssb-patchwork`
- [x] `steam-rom-manager` — https://github.com/NixOS/nixpkgs/pull/590999
- [ ] `sunsama`
- [ ] `timeular`
- [x] `trezor-suite` — https://github.com/NixOS/nixpkgs/pull/590997
- [x] `trucky` — https://github.com/NixOS/nixpkgs/pull/590592
- [ ] `tutanota-desktop`
- [ ] `upscayl`
- [ ] `vial`
- [x] `vita3k` — https://github.com/NixOS/nixpkgs/pull/588506
- [ ] `volanta`
- [x] `wootility` — https://github.com/NixOS/nixpkgs/pull/590089
- [ ] `wowup-cf`
- [x] `xlights` — https://github.com/NixOS/nixpkgs/pull/589661
- [ ] `xnviewmp` — https://github.com/NixOS/nixpkgs/pull/590995
- [x] `zecwallet-lite` — https://github.com/NixOS/nixpkgs/pull/590589
- [x] `zettlr` — https://github.com/NixOS/nixpkgs/pull/590992

---
GitHub: https://github.com/NixOS/nixpkgs/issues/578068
