From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grsec: 4.8.6 -> 4.8.7
Date: Thu, 10 Nov 2016 02:46:45 +0000
Message-ID: <20302.patch.fa180d0d6357@nixpkgs.nixlore.dev>
In-Reply-To: <20302@nixpkgs.nixlore.dev>
References: <20302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20302/commits/fa180d0d6357efb175c8e0c7543875375f5c8602
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/patches.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index 98f89508fc1f..3d4ba5d2b58d 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -86,9 +86,9 @@ rec {
   };
 
   grsecurity_testing = grsecPatch
-    { kver   = "4.8.6";
-      grrev  = "201611091800";
-      sha256 = "09kz4mjsrjixwvr8hf4q1lwk1miqb3mq6i6adzrha7c5s6c940x0";
+    { kver   = "4.8.7";
+      grrev  = "201611102210";
+      sha256 = "1n7avhvzy4njf9wky38l99i18v1rr05bgspivnp440j8d6nh60nh";
     };
 
   # This patch relaxes grsec constraints on the location of usermode helpers,
