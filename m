From: "Michael Fitzmayer" <mail@michael-fitzmayer.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add mupf to maintainer-list.nix
Date: Sat, 16 Jun 2018 20:34:54 +0000
Message-ID: <42111.patch.374fe24c2103@nixpkgs.nixlore.dev>
In-Reply-To: <42111@nixpkgs.nixlore.dev>
References: <42111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42111/commits/374fe24c210375cc25677c91e694880909fe4e8d
X-GitHub-Login: mupfdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 246a6d06cec2..16d223d97b46 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2690,6 +2690,11 @@
     github = "muflax";
     name = "Stefan Dorn";
   };
+  mupf = {
+    email = "mail@michael-fitzmayer.de";
+    github = "mupfelofen-de";
+    name = "Michael Fitzmayer";
+  };
   myrl = {
     email = "myrl.0xf@gmail.com";
     github = "myrl";
