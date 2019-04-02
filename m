From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Meson overrides compiler, ignoring stdenv
Date: Tue, 02 Apr 2019 18:11:05 +0000
Message-ID: <58831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58831
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I build a meson package (e.g. gnome-builder) with changed `stdenv` (e.g to `gcc8Stdenv`) it still builds with the compiler used by Meson:

https://github.com/NixOS/nixpkgs/blob/7c337cc807f2618e5f162a647e974cffcda86122/pkgs/development/tools/build-managers/meson/default.nix#L60

cc @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58831
