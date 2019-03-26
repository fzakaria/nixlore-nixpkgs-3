From: "Anatolii Prylutskyi" <anpryl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add anpryl as maintainer
Date: Tue, 26 Mar 2019 05:36:31 +0000
Message-ID: <58336.patch.2f4e93a67ba1@nixpkgs.nixlore.dev>
In-Reply-To: <58336@nixpkgs.nixlore.dev>
References: <58336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58336/commits/2f4e93a67ba1d1237cb6997cec31b803fa2d7344
X-GitHub-Login: anpryl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cd03d063cd64..4a14aff02d44 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -370,6 +370,11 @@
     github = "ankhers";
     name = "Justin Wood";
   };
+  anpryl = {
+    email = "anpryl@gmail.com";
+    github = "anpryl";
+    name = "Anatolii Prylutskyi";
+  };
   anton-dessiatov = {
     email = "anton.dessiatov@gmail.com";
     github = "anton-dessiatov";
