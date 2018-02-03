From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] gitignore Doxygen files
Date: Sat, 03 Feb 2018 15:38:00 +0000
Message-ID: <34558.patch.f4c3401c9a41@nixpkgs.nixlore.dev>
In-Reply-To: <34558@nixpkgs.nixlore.dev>
References: <34558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34558/commits/f4c3401c9a419cc1570294a8206fcda7caaede22
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/.gitignore b/.gitignore
index dba957f76620..a4762c8d4d6e 100644
--- a/.gitignore
+++ b/.gitignore
@@ -13,4 +13,6 @@ result-*
 .DS_Store
 
 /pkgs/development/libraries/qt-5/*/tmp/
-/pkgs/desktops/kde-5/*/tmp/
\ No newline at end of file
+/pkgs/desktops/kde-5/*/tmp/
+html
+latex
