From: "Alexandre Peyroux" <alex@xn--wxa.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] grammalecte: delete unused file
Date: Wed, 23 Aug 2017 15:15:27 +0000
Message-ID: <28510.patch.62e4a155d767@nixpkgs.nixlore.dev>
In-Reply-To: <28510@nixpkgs.nixlore.dev>
References: <28510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28510/commits/62e4a155d767e2e9650e600b9e502ee18bbc5bd9
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/grammalecte/spellchecker.patch   | 13 -------------
 1 file changed, 13 deletions(-)
 delete mode 100644 pkgs/development/python-modules/grammalecte/spellchecker.patch

diff --git a/pkgs/development/python-modules/grammalecte/spellchecker.patch b/pkgs/development/python-modules/grammalecte/spellchecker.patch
deleted file mode 100644
index 151eaa62f4a5..000000000000
--- a/pkgs/development/python-modules/grammalecte/spellchecker.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/spellchecker.py b/spellchecker.py
-index 37ac0ea..a60b3a9 100644
---- a/spellchecker.py
-+++ b/spellchecker.py
-@@ -2,7 +2,7 @@
- # Wrapper for the IBDAWG class.
- # Useful to check several dictionaries at once.
- 
--import ibdawg
-+from grammalecte import ibdawg
- 
- 
- dDictionaries = {
