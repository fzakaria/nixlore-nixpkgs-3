From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove enchant1
Date: Fri, 06 Apr 2018 11:19:28 +0000
Message-ID: <38506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38506
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enchant 2 (now the default) is long supported by most packages.

The following packages need to be updated or removed:

- [x] gtkspell2 (dead): https://github.com/NixOS/nixpkgs/pull/211182
- [x] xiphos: https://github.com/NixOS/nixpkgs/pull/154796
- [x] subtitleeditor: #154146
- [x] xneur: https://github.com/NixOS/nixpkgs/pull/211086 (contains the removal of enchant1)
- [x] gnome2.gtkhtml (dead): https://github.com/NixOS/nixpkgs/pull/210822
- [x] gnome2.gtkhtml4 (dead): https://github.com/NixOS/nixpkgs/pull/154796
- [x] gnome.gtkhtml (dead?): https://github.com/NixOS/nixpkgs/pull/210822
- [x] php.extensions.enchant: https://github.com/NixOS/nixpkgs/pull/211192

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38506
