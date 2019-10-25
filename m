From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspell: 0.60.6.1 -> 0.60.8
Date: Fri, 25 Oct 2019 15:47:16 +0000
Message-ID: <71242.r307295356@nixpkgs.nixlore.dev>
In-Reply-To: <71242@nixpkgs.nixlore.dev>
References: <71242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71242#pullrequestreview-307295356
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I could build most direct reverse-deps

---
Result of `nix-review pr 71242` [1](https://github.com/Mic92/nix-review)

  1 package failed to build:
- retext (enchant2 ,gnome3.empathy ,gnome3.epiphany ,gnome3.evince ,gnome3.evolution-data-server ,gnome3.evolution_data_server ,gnome3.folks ,gnome3.gfbgraph ,gnome3.gitg ,gnome3.gnome-notes ,gnome3.gnome-online-accounts ,gnome3.gnome-photos ,gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_online_accounts ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal ,gnome3.grilo-plugins ,gnome3.gspell ,gnome3.libgdata ,gnome3.libgepub ,libsForQt512.fcitx-qt5 ,gnome3.libzapojit ,gnome3.shotwell ,gnome3.tracker-miners ,gnome3.yelp)

  18 package were build:
- aspell (enchant2 ,gnome3.empathy ,gnome3.epiphany ,gnome3.evince ,gnome3.evolution-data-server ,gnome3.evolution_data_server ,gnome3.folks ,gnome3.gfbgraph ,gnome3.gitg ,gnome3.gnome-notes ,gnome3.gnome-online-accounts ,gnome3.gnome-photos ,gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_online_accounts ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal ,gnome3.grilo-plugins ,gnome3.gspell ,gnome3.libgdata ,gnome3.libgepub ,libsForQt512.fcitx-qt5 ,gnome3.libzapojit ,gnome3.shotwell ,gnome3.tracker-miners ,gnome3.yelp)
  - ding (enchant2 ,gnome3.empathy ,gnome3.epiphany ,gnome3.evince ,gnome3.evolution-data-server ,gnome3.evolution_data_server ,gnome3.folks ,gnome3.gfbgraph ,gnome3.gitg ,gnome3.gnome-notes ,gnome3.gnome-online-accounts ,gnome3.gnome-photos ,gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_online_accounts ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal ,gnome3.grilo-plugins ,gnome3.gspell ,gnome3.libgdata ,gnome3.libgepub ,libsForQt512.fcitx-qt5 ,gnome3.libzapojit ,gnome3.shotwell ,gnome3.tracker-miners ,gnome3.yelp)
  - eiskaltdcpp (enchant2 ,gnome3.empathy ,gnome3.epiphany ,gnome3.evince ,gnome3.evolution-data-server ,gnome3.evolution_data_server ,gnome3.folks ,gnome3.gfbgraph ,gnome3.gitg ,gnome3.gnome-notes ,gnome3.gnome-online-accounts ,gnome3.gnome-photos ,gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_online_accounts ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal ,gnome3.grilo-plugins ,gnome3.gspell ,gnome3.libgdata ,gnome3.libgepub ,libsForQt512.fcitx-qt5 ,gnome3.libzapojit ,gnome3.shotwell ,gnome3.tracker-miners ,gnome3.yelp)
  - enchant (enchant2 ,gnome3.empathy ,gnome3.epiphany ,gnome3.evince ,gnome3.evolution-data-server ,gnome3.evolution_data_server ,gnome3.folks ,gnome3.gfbgraph ,gnome3.gitg ,gnome3.gnome-notes ,gnome3.gnome-online-accounts ,gnome3.gnome-photos ,gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_online_accounts ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal ,gnome3.grilo-plugins ,gnome3.gspell ,gnome3.libgdata ,gnome3.libgepub ,libsForQt512.fcitx-qt5 ,gnome3.libzapojit ,gnome3.shotwell ,gnome3.tracker-miners ,gnome3.yelp)
  - enchant1 (enchant2 ,gnome3.empathy ,gnome3.epiphany ,gnome3.evince ,gnome3.evolution-data-server ,gnome3.evolution_data_server ,gnome3.folks ,gnome3.gfbgraph ,gnome3.gitg ,gnome3.gnome-notes ,gnome3.gnome-online-accounts ,gnome3.gnome-photos ,gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_online_accounts ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal ,gnome3.grilo-plugins ,gnome3.gspell ,gnome3.libgdata ,gnome3.libgepub ,libsForQt512.fcitx-qt5 ,gnome3.libzapojit ,gnome3.shotwell ,gnome3.tracker-miners ,gnome3.yelp)
  - gnustep.base (enchant2 ,gnome3.empathy ,gnome3.epiphany ,gnome3.evince ,gnome3.evolution-data-server ,gnome3.evolution_data_server ,gnome3.folks ,gnome3.gfbgraph ,gnome3.gitg ,gnome3.gnome-notes ,gnome3.gnome-online-accounts ,gnome3.gnome-photos ,gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_online_accounts ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal ,gnome3.grilo-plugins ,gnome3.gspell ,gnome3.libgdata ,gnome3.libgepub ,libsForQt512.fcitx-qt5 ,gnome3.libzapojit ,gnome3.shotwell ,gnome3.tracker-miners ,gnome3.yelp)
  - gtkspell2 (enchant2 ,gnome3.empathy ,gnome3.epiphany ,gnome3.evince ,gnome3.evolution-data-server ,gnome3.evolution_data_server ,gnome3.folks ,gnome3.gfbgraph ,gnome3.gitg ,gnome3.gnome-notes ,gnome3.gnome-online-accounts ,gnome3.gnome-photos ,gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_online_accounts ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal ,gnome3.grilo-plugins ,gnome3.gspell ,gnome3.libgdata ,gnome3.libgepub ,libsForQt512.fcitx-qt5 ,gnome3.libzapojit ,gnome3.shotwell ,gnome3.tracker-miners ,gnome3.yelp)
  - gtkspell3 (enchant2 ,gnome3.empathy ,gnome3.epiphany ,gnome3.evince ,gnome3.evolution-data-server ,gnome3.evolution_data_server ,gnome3.folks ,gnome3.gfbgraph ,gnome3.gitg ,gnome3.gnome-notes ,gnome3.gnome-online-accounts ,gnome3.gnome-photos ,gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_online_accounts ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal ,gnome3.grilo-plugins ,gnome3.gspell ,gnome3.libgdata ,gnome3.libgepub ,libsForQt512.fcitx-qt5 ,gnome3.libzapojit ,gnome3.shotwell ,gnome3.tracker-miners ,gnome3.yelp)
  - jucipp (enchant2 ,gnome3.empathy ,gnome3.epiphany ,gnome3.evince ,gnome3.evolution-data-server ,gnome3.evolution_data_server ,gnome3.folks ,gnome3.gfbgraph ,gnome3.gitg ,gnome3.gnome-notes ,gnome3.gnome-online-accounts ,gnome3.gnome-photos ,gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_online_accounts ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal ,gnome3.grilo-plugins ,gnome3.gspell ,gnome3.libgdata ,gnome3.libgepub ,libsForQt512.fcitx-qt5 ,gnome3.libzapojit ,gnome3.shotwell ,gnome3.tracker-miners ,gnome3.yelp)
  - onboard (enchant2 ,gnome3.empathy ,gnome3.epiphany ,gnome3.evince ,gnome3.evolution-data-server ,gnome3.evolution_data_server ,gnome3.folks ,gnome3.gfbgraph ,gnome3.gitg ,gnome3.gnome-notes ,gnome3.gnome-online-accounts ,gnome3.gnome-photos ,gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_online_accounts ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal ,gnome3.grilo-plugins ,gnome3.gspell ,gnome3.libgdata ,gnome3.libgepub ,libsForQt512.fcitx-qt5 ,gnome3.libzapojit ,gnome3.shotwell ,gnome3.tracker-miners ,gnome3.yelp)
  - paperwork (enchant2 ,gnome3.empathy ,gnome3.epiphany ,gnome3.evince ,gnome3.evolution-data-server ,gnome3.evolution_data_server ,gnome3.folks ,gnome3.gfbgraph ,gnome3.gitg ,gnome3.gnome-notes ,gnome3.gnome-online-accounts ,gnome3.gnome-photos ,gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_online_accounts ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal ,gnome3.grilo-plugins ,gnome3.gspell ,gnome3.libgdata ,gnome3.libgepub ,libsForQt512.fcitx-qt5 ,gnome3.libzapojit ,gnome3.shotwell ,gnome3.tracker-miners ,gnome3.yelp)
  - perl528Packages.TextAspell (enchant2 ,gnome3.empathy ,gnome3.epiphany ,gnome3.evince ,gnome3.evolution-data-server ,gnome3.evolution_data_server ,gnome3.folks ,gnome3.gfbgraph ,gnome3.gitg ,gnome3.gnome-notes ,gnome3.gnome-online-accounts ,gnome3.gnome-photos ,gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_online_accounts ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal ,gnome3.grilo-plugins ,gnome3.gspell ,gnome3.libgdata ,gnome3.libgepub ,libsForQt512.fcitx-qt5 ,gnome3.libzapojit ,gnome3.shotwell ,gnome3.tracker-miners ,gnome3.yelp)
  - perl530Packages.TextAspell (enchant2 ,gnome3.empathy ,gnome3.epiphany ,gnome3.evince ,gnome3.evolution-data-server ,gnome3.evolution_data_server ,gnome3.folks ,gnome3.gfbgraph ,gnome3.gitg ,gnome3.gnome-notes ,gnome3.gnome-online-accounts ,gnome3.gnome-photos ,gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_online_accounts ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal ,gnome3.grilo-plugins ,gnome3.gspell ,gnome3.libgdata ,gnome3.libgepub ,libsForQt512.fcitx-qt5 ,gnome3.libzapojit ,gnome3.shotwell ,gnome3.tracker-miners ,gnome3.yelp)
  - pidgin (enchant2 ,gnome3.empathy ,gnome3.epiphany ,gnome3.evince ,gnome3.evolution-data-server ,gnome3.evolution_data_server ,gnome3.folks ,gnome3.gfbgraph ,gnome3.gitg ,gnome3.gnome-notes ,gnome3.gnome-online-accounts ,gnome3.gnome-photos ,gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_online_accounts ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal ,gnome3.grilo-plugins ,gnome3.gspell ,gnome3.libgdata ,gnome3.libgepub ,libsForQt512.fcitx-qt5 ,gnome3.libzapojit ,gnome3.shotwell ,gnome3.tracker-miners ,gnome3.yelp)
  - scowl (enchant2 ,gnome3.empathy ,gnome3.epiphany ,gnome3.evince ,gnome3.evolution-data-server ,gnome3.evolution_data_server ,gnome3.folks ,gnome3.gfbgraph ,gnome3.gitg ,gnome3.gnome-notes ,gnome3.gnome-online-accounts ,gnome3.gnome-photos ,gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_online_accounts ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal ,gnome3.grilo-plugins ,gnome3.gspell ,gnome3.libgdata ,gnome3.libgepub ,libsForQt512.fcitx-qt5 ,gnome3.libzapojit ,gnome3.shotwell ,gnome3.tracker-miners ,gnome3.yelp)
  - texmacs (enchant2 ,gnome3.empathy ,gnome3.epiphany ,gnome3.evince ,gnome3.evolution-data-server ,gnome3.evolution_data_server ,gnome3.folks ,gnome3.gfbgraph ,gnome3.gitg ,gnome3.gnome-notes ,gnome3.gnome-online-accounts ,gnome3.gnome-photos ,gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_online_accounts ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal ,gnome3.grilo-plugins ,gnome3.gspell ,gnome3.libgdata ,gnome3.libgepub ,libsForQt512.fcitx-qt5 ,gnome3.libzapojit ,gnome3.shotwell ,gnome3.tracker-miners ,gnome3.yelp)
  - weechat-unwrapped (enchant2 ,gnome3.empathy ,gnome3.epiphany ,gnome3.evince ,gnome3.evolution-data-server ,gnome3.evolution_data_server ,gnome3.folks ,gnome3.gfbgraph ,gnome3.gitg ,gnome3.gnome-notes ,gnome3.gnome-online-accounts ,gnome3.gnome-photos ,gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_online_accounts ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal ,gnome3.grilo-plugins ,gnome3.gspell ,gnome3.libgdata ,gnome3.libgepub ,libsForQt512.fcitx-qt5 ,gnome3.libzapojit ,gnome3.shotwell ,gnome3.tracker-miners ,gnome3.yelp)
  - xmlcopyeditor (enchant2 ,gnome3.empathy ,gnome3.epiphany ,gnome3.evince ,gnome3.evolution-data-server ,gnome3.evolution_data_server ,gnome3.folks ,gnome3.gfbgraph ,gnome3.gitg ,gnome3.gnome-notes ,gnome3.gnome-online-accounts ,gnome3.gnome-photos ,gnome3.gnome-tweak-tool ,gnome3.gnome_control_center ,gnome3.gnome_online_accounts ,gnome3.gnome_session ,gnome3.gnome_shell ,gnome3.gnome_terminal ,gnome3.grilo-plugins ,gnome3.gspell ,gnome3.libgdata ,gnome3.libgepub ,libsForQt512.fcitx-qt5 ,gnome3.libzapojit ,gnome3.shotwell ,gnome3.tracker-miners ,gnome3.yelp)

---
`retext` failure is only because chardet override fails during patching phase :
```console
builder for '/nix/store/y3j9jfr8vcjzfyxi4x8yz12abdhqv5ws-python3.7-chardet-3.0.4.drv' failed with exit code 1; last 10 log lines:
  Perhaps you used the wrong -p or --strip option?
  The text leading up to this was:
  --------------------------
  |--- a/test.py
  |+++ b/test.py
  --------------------------
  File to patch: 
  Skip this patch? [y] 
  Skipping patch.
  1 out of 1 hunk ignored
cannot build derivation '/nix/store/ziql73my8d0al1yijsqazfl3vpfchpr4-python3-3.7.5-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ij9y77a63259gd8y76g4lf8qgzw8m4i1-retext-7.0.4.drv': 1 dependencies couldn't be built
```
It's already failing on Hydra and is unrelated to this change

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
