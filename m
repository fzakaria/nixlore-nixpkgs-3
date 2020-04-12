From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ibus-anthy doesn't include kasumi
Date: Sun, 12 Apr 2020 14:52:21 +0000
Message-ID: <85082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85082
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently on b0c285807d6a9f1b7562ec417c24fa1a30ecc31a.

`ibus-anthy` looks like it doesn't have `kasumi`: despite having `i18n.inputMethod.ibus.engines = [ pkgs.ibus-engines.anthy ];`, when going in the graphical interface for `anthy` (Left Click > Preferences - Anthy > Dictionary), it points the dictionary edition commands to non-existing files, which in turns results in the user dictionary being impossible to edit.

cc @ericsagnes @gebner as maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85082
