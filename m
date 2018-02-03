From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] cleanup
Date: Sat, 03 Feb 2018 15:38:05 +0000
Message-ID: <34558.patch.a292aa848e52@nixpkgs.nixlore.dev>
In-Reply-To: <34558@nixpkgs.nixlore.dev>
References: <34558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34558/commits/a292aa848e52819bc217c7895cf7f2990750efd5
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 Doxyfile | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Doxyfile b/Doxyfile
index bbe7534cb22b..004218f6d66f 100644
--- a/Doxyfile
+++ b/Doxyfile
@@ -25,3 +25,4 @@ HTML_FOOTER            = doxygen/footer.html
 
 #HTML_EXTRA_STYLESHEET  = doxygen/customdoxygen.css
 #HTML_EXTRA_FILES       = doxygen/doxy-boot.js
+DISABLE_INDEX = YES
