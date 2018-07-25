From: "Duarte David" <deltaduartedavid@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add deltaevo as maintainer
Date: Wed, 25 Jul 2018 16:37:23 +0000
Message-ID: <44101.patch.cd907b55e9e2@nixpkgs.nixlore.dev>
In-Reply-To: <44101@nixpkgs.nixlore.dev>
References: <44101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44101/commits/cd907b55e9e258fc71f6ff88d74de6721cbb2bb6
X-GitHub-Login: DeltaEvo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2b5fbd67dfb1..a7efcdf5d84a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -926,6 +926,11 @@
     github = "deepfire";
     name = "Kosyrev Serge";
   };
+  deltaevo = {
+    email = "deltaduartedavid@gmail.com";
+    github = "DeltaEvo";
+    name = "Duarte David";
+  };
   demin-dmitriy = {
     email = "demindf@gmail.com";
     github = "demin-dmitriy";
