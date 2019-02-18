From: "petrkr" <petrkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot mix incompatbile Qt library after commit af6b20c (release 18.09)
Date: Mon, 18 Feb 2019 12:35:38 +0000
Message-ID: <55994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55994
X-GitHub-Login: petrkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After commit af6b20c0fa14c3907ecf9836cef4d53e07baf515 KDE desktop won't run and journalctl says:

`org.kde.ActivityManager: Cannot mix incompatible Qt library (version 0x50b01) with this library (0x50b03)`

### Steps to reproduce
nix rebuild with nixpkgs pointed to commit af6b20c0fa14c3907ecf9836cef4d53e07baf515

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55994
