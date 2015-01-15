From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/30] gitignore: ignore autonix tmp files
Date: Thu, 15 Jan 2015 16:15:40 +0000
Message-ID: <5786.patch.05e5bd4e3abb@nixpkgs.nixlore.dev>
In-Reply-To: <5786@nixpkgs.nixlore.dev>
References: <5786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5786/commits/05e5bd4e3abb69310cbf675192a7925a517f851c
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/.gitignore b/.gitignore
index 16aaf68b70b3..337672a92dd7 100644
--- a/.gitignore
+++ b/.gitignore
@@ -10,4 +10,8 @@ result-*
 /doc/manual.pdf
 .version-suffix
 
-.DS_Store
\ No newline at end of file
+.DS_Store
+
+/pkgs/applications/kde-apps-*/tmp/
+/pkgs/development/libraries/kde-frameworks-*/tmp/
+/pkgs/desktops/plasma-*/tmp/
\ No newline at end of file
