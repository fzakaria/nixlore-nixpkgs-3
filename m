From: "algorithmiker" <104317939+algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix link to nixpkgs manual in nixos docs header
Date: Wed, 16 Dec 2026 16:21:47 +0000
Message-ID: <603255.patch.8645473bf9cc@nixpkgs.nixlore.dev>
In-Reply-To: <603255@nixpkgs.nixlore.dev>
References: <603255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603255/commits/8645473bf9cccdc3025906cd652d8b3230ac8498
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it was mistakenly pointing to the nixos manual (back to the same page)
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
