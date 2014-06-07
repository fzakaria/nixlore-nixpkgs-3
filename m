From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update feh from 2.11 to 2.12.
Date: Sat, 07 Jun 2014 12:57:55 +0000
Message-ID: <2860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2860
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The relevant source code of giblib was imported into feh,
therefore giblib is no longer a dependency. Now the only
expression depending on giblib is scrot.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2860
base-commit: 4dd5496bd427f29cffc295ad00ba47476cba303c
