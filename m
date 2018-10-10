From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gfortran: don't enable Objective-C{,++} on darwin
Date: Wed, 10 Oct 2018 22:45:33 +0000
Message-ID: <48184.patch.02efd7dd46fa@nixpkgs.nixlore.dev>
In-Reply-To: <48184@nixpkgs.nixlore.dev>
References: <48184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48184/commits/02efd7dd46fa393af44875da21c48d41de388401
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2548afe22f58..88ad5c8ded0b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6683,6 +6683,8 @@ with pkgs;
     langFortran = true;
     langCC = false;
     langC = false;
+    langObjC = false;
+    langObjCpp = false;
     profiledCompiler = false;
   });
 
@@ -6691,6 +6693,8 @@ with pkgs;
     langFortran = true;
     langCC = false;
     langC = false;
+    langObjC = false;
+    langObjCpp = false;
     profiledCompiler = false;
   });
 
@@ -6699,6 +6703,8 @@ with pkgs;
     langFortran = true;
     langCC = false;
     langC = false;
+    langObjC = false;
+    langObjCpp = false;
     profiledCompiler = false;
   });
 
@@ -6707,6 +6713,8 @@ with pkgs;
     langFortran = true;
     langCC = false;
     langC = false;
+    langObjC = false;
+    langObjCpp = false;
     profiledCompiler = false;
   });
 
@@ -6715,6 +6723,8 @@ with pkgs;
     langFortran = true;
     langCC = false;
     langC = false;
+    langObjC = false;
+    langObjCpp = false;
     profiledCompiler = false;
   });
 
