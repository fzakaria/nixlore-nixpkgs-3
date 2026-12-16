From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: fix Nixpkgs link in manual header
Date: Wed, 16 Dec 2026 18:59:00 +0000
Message-ID: <603346.patch.7881f6e06d9f@nixpkgs.nixlore.dev>
In-Reply-To: <603346@nixpkgs.nixlore.dev>
References: <603346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603346/commits/7881f6e06d9f0572795aa1e8c8a6987d53ceb9f2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9785f206d99fc83af75573f78c32f783cb23e87b)
---
 nixos/doc/manual/header.html | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/header.html b/nixos/doc/manual/header.html
index d306c46848c4..3705962cace8 100644
--- a/nixos/doc/manual/header.html
+++ b/nixos/doc/manual/header.html
@@ -1,6 +1,6 @@
 <div class="manual-header">
     <nav class="manual-header--tabs">
-        <a class="manual-header--tab" href="https://nixos.org/manual/nixos/stable/">Nixpkgs</a>
+        <a class="manual-header--tab" href="https://nixos.org/manual/nixpkgs/stable/">Nixpkgs</a>
         <a class="manual-header--tab manual-header--tab-active" href="#">NixOS</a>
     </nav>
     <span class="manual-header--title">NixOS Manual</span>
