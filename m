From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some packages will no longer build with Inkscape 1.0
Date: Tue, 05 May 2020 11:57:40 +0000
Message-ID: <86930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86930
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After https://github.com/NixOS/nixpkgs/pull/85169, these packages will no longer build:

- [ ] adapta-gtk-theme
- [ ] arx-libertatis – https://github.com/arx/ArxLibertatis/pull/256, https://github.com/dm0-/ArxLibertatis/commit/60faf97edaba362ba1a8e1280766e102e48c7726#diff-15a99766ff4ff7cc41f6b4c436ceb63f
- [x] emojione fixed by https://github.com/NixOS/nixpkgs/pull/97862
- [ ] gnome3.gnome-documents – https://gitlab.gnome.org/GNOME/gnome-documents/-/merge_requests/31
- [ ] mojave-gtk-theme
- [ ] numix-solarized-gtk-theme
- [x] plata-theme
- [x] pantheon.elementary-icon-theme https://github.com/NixOS/nixpkgs/pull/87136
- [ ] dblatex https://sourceforge.net/p/dblatex/dblatex/merge-requests/4/
- [x] twemoji-color-font – https://github.com/eosrei/twemoji-color-font/pull/82 & https://github.com/eosrei/twemoji-color-font/pull/90, fixed by https://github.com/NixOS/nixpkgs/pull/97862
- [x] wpa_supplicant_gui – http://lists.infradead.org/pipermail/hostap/2020-May/041659.html, fixed in 219382bf283
- [ ] arc-theme
- [ ] bibata-cursors
- [ ] bibata-extra-cursors
- [ ] bibata-cursors-translucent
- [ ] capitaine-cursors
- [ ] fim
- [ ] mate-utils
- [x] numix-cursor-theme
- [ ] pop-gtk-theme

Please help creating patches and adding them to nixpkgs.

_Originally posted by @jtojnar in https://github.com/NixOS/nixpkgs/pull/85169#issuecomment-623995720_

cc `lib.concatMapStringsSep ", " (m: "@${m.github}") (lib.unique (lib.concatMap (p: p.meta.maintainers or []) [adapta-gtk-theme arx-libertatis emojione gnome3.gnome-documents mojave-gtk-theme numix-solariz`:
@romildo, @rnhmjoj, @abbradar, @hedning, @jtojnar, @worldofpeace, @offlinehacker, @tadfisher, @infinisil, @fgaz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86930
