From: "ac273043" <antoine.choquet@cea.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: fix wrong url in the manual header which redirects to nixpkgs
Date: Mon, 14 Dec 2026 12:55:06 +0000
Message-ID: <602313.patch.522039fcec87@nixpkgs.nixlore.dev>
In-Reply-To: <602313@nixpkgs.nixlore.dev>
References: <602313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602313/commits/522039fcec8792f12849be3d7ee13a2fa4c37387
X-GitHub-Login: achoqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
