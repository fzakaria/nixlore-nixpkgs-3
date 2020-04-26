From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qt applications cannot find qt translations
Date: Sun, 26 Apr 2020 12:20:35 +0000
Message-ID: <86054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86054
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If qt application uses `QLibraryInfo::location(QLibraryInfo::TranslationsPath)` (see [docs](https://doc.qt.io/qt-5/qlibraryinfo.html)) to get location of qt translations, it will get `/nix/store/n2zczzqp7dwc2kmf3s82wymw08asdhi6-qtbase-5.12.7/translations`, while qt translations actually live in separate derivation `/nix/store/725gncv0pvf9izasn55w5mcv8f6bcx3n-qttranslations-5.12.7/translations`.

**Notify maintainers**

@ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86054
