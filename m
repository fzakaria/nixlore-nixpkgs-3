From: "David Meister" <thedavidmeister@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] fix fatal in maintainer-list.nix
Date: Sun, 07 Apr 2019 12:23:48 +0000
Message-ID: <59111.patch.1cfb4e29fba8@nixpkgs.nixlore.dev>
In-Reply-To: <59111@nixpkgs.nixlore.dev>
References: <59111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59111/commits/1cfb4e29fba8805d0b178150bc9e859d456c8bab
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 70fa2dc99a01..9227a8187068 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4882,6 +4882,7 @@
     email = "thedavidmeister@gmail.com";
     github = "thedavidmeister";
     name = "David Meister";
+  };
   thesola10 = {
     email = "thesola10@bobile.fr";
     github = "thesola10";
