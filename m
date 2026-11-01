From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Node.js 22 end-of-life
Date: Sun, 01 Nov 2026 18:52:13 +0000
Message-ID: <581880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581880
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261101185213.5ATkluDQG56AW3zCPH0vtlrGyf9GkmiRS0-zISCfgDU@z>

Node 22 will go end-of-life on April 30, 2027 (with the Nixpkgs release 26.11 still having 2 months left in its support). Let's migrate everything we can off of it, and (ideally) drop it before the release.

Please make sure to mention "Tracking: #581880" in all pull request descriptions that help this effort. **Please do not leave a comment here just to say that you made a PR, it will ping many people and there's no need.** Just reference this issue in the PR.

- [x] `affine` (@xiaoxiangmoe) #598003
- [x] `antares` (@hatch01) https://github.com/NixOS/nixpkgs/pull/581924
- [x] `ares-cli` (@rucadi) #598006
- [x] `ariang` (@Stunkymonkey) #589129
- [x] `astro-language-server` #581825
- [ ] `aw-webui` (in `pkgs/applications/office/activitywatch/default.nix`) (@huantianad)
- [x] `bitwarden-cli` (@xiaoxiangmoe @dotlambda @caverav) #581914
- [x] `bloodhound-ce` (@42LoCo42) #582772
- [x] `bluesky-pds` (@t4ccer @isabelroses) https://github.com/NixOS/nixpkgs/pull/589455
- [x] `browser-sync` (@wrvsrx)
- [x] `bruno-cli` (@gepbird @kashw2 @mattpolzin @water-sucks @samirbgno) https://github.com/NixOS/nixpkgs/pull/582079
- [x] `bruno` (@gepbird @kashw2 @mattpolzin @water-sucks @starsep @samirbgno) https://github.com/NixOS/nixpkgs/pull/582079
- [x] `bs-manager` (@Mistyttm @Scrumplex @ImSapphire @TomaSajt) https://github.com/NixOS/nixpkgs/pull/581959
- [x] `coc-yank` (**no maintainers**) #590723
- [x] `corteza` (@Prince213 @eljamm @ethancedwards8 @phanirithvij) https://github.com/NixOS/nixpkgs/pull/582134
- [x] `cross-seed` (@mk3z) https://github.com/NixOS/nixpkgs/pull/596562
- [ ] `discourse` (@leona-ya @talyz)
- [ ] `dl-librescore` (@yzhou216) #585290
- [x] `fauna-shell` (**no maintainers**) https://github.com/NixOS/nixpkgs/pull/582319
- [x] `firebase-tools` (@sarahec) #583259
- [x] `fosrl-pangolin` (@jackrosenberg @water-sucks) #580004
- [ ] `fx-cast-bridge` (@Bot-wxt1221) #609022
- [x] `gancio` (@jbgi) #585316
- [x] `gancioPlugins.telegram-bridge` (@jbgi) #585316
- [x] `gemini-cli` (@xiaoxiangmoe @caverav) #603266
- [x] `gitlab-duo` (@afontaine) #584109
- [x] `gitlab` (@gabyx @krav @leona-ya @talyz @yayayayaka) #582180
- [ ] `glitchtip.frontend` (@Defelo @felbinger)
- [ ] `gsd` (@otavio) #581972
- [x] `hister` (@4evy) #593627
- [x] `home-assistant-custom-lovelace-modules.plotly-chart-card` (@mweinelt) #583840
- [ ] `inshellisense` (@malob)
- [x] `jellystat` (@Mistyttm) https://github.com/NixOS/nixpkgs/pull/582102
- [x] `karakeep` (@three) https://github.com/NixOS/nixpkgs/pull/582444
- [x] `kdePackages.krohnkite` (@Ben9986 @dramforever) #582987
- [x] `lakefs` (@philocalyst) #605600
- [x] `legendsviewer-next` (in `pkgs/by-name/le/legendsviewer-next/frontend.nix`) (@donottellmetonottellyou) https://github.com/NixOS/nixpkgs/pull/581919
- [x] `mainsail` (@lovesegfault @Wulfsta) #582017
- [x] `mastodon` #581826
- [ ] `matrix-appservice-irc` (@rhysmdnz)
- [x] `meshcentral` (@samirbgno) #590715
- [ ] `mjolnir` (@jojosch)
- [x] `mullvad-vpn` (@airone01 @jackrosenberg @SigmaSquadron) #583619
- [x] `nextcloud*Packages.apps.recognize` (@beardhatcode) #589576
- [ ] `openbao.ui` (@brianmay @emilylange)
- [ ] `openscreen` (@EtienneLescot)
- [ ] `openvscode-server` (@dguenther @emilytrau)
- [x] `paisa` (@skowalak) https://github.com/NixOS/nixpkgs/pull/581906
- [x] `paseo-hub` (@adamcstephens) https://github.com/NixOS/nixpkgs/pull/582064
- [x] `paseo` (@adamcstephens) https://github.com/NixOS/nixpkgs/pull/582064
- [x] `picgo` (@qrzbing) #600198
- [x] `readeck` (@JulienMalka @linsui) https://github.com/NixOS/nixpkgs/pull/582236
- [x] `recordly` (@bittner) #583571
- [ ] `rstudio` (@TomaSajt)
- [x] `rtl` (@prusnak) https://github.com/NixOS/nixpkgs/pull/586087
- [ ] `seerr` (@camillemndn @fallenbagel)
- [x] `send` (@Moraxyc @MrSom3body) https://github.com/NixOS/nixpkgs/pull/582123
- [x] `sharkey` (@hesiod) #588119
- [x] `shopify-cli` #581827
- [x] `sieve-editor-gui` (@Silver-Golden @fugidev) https://github.com/NixOS/nixpkgs/pull/582246
- [x] `subfont` (@dav-wolff) https://github.com/NixOS/nixpkgs/pull/582152
- [x] `super-productivity` (@pineapplehunter @tebriel) https://github.com/NixOS/nixpkgs/pull/582386
- [ ] `swiftPackages.swift-docc-render` (@reckenrode @Samasaur1 @stephank)
- [x] `tandoor-recipes.frontend` (@jvanbruegge @ryand56) https://github.com/NixOS/nixpkgs/pull/580469
- [x] `thunderhub` (@prusnak) https://github.com/NixOS/nixpkgs/pull/586097
- [x] `vtsls` (@kuglimon) https://github.com/NixOS/nixpkgs/pull/582328
- [x] `webcord` (@eclairevoyant @huantianad @NotAShelf) https://github.com/NixOS/nixpkgs/pull/581966
- [x] ~~`wg-access-server` (@xanderio)~~ dropped in #588317
- [x] `zotero` (@Mynacol) https://github.com/NixOS/nixpkgs/pull/582165
- [x] `zx` (@jlbribeiro) #603258

---
GitHub: https://github.com/NixOS/nixpkgs/issues/581880
