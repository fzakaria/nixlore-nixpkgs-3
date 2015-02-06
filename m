From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] git ignore ctags file
Date: Fri, 06 Feb 2015 17:30:27 +0000
Message-ID: <6204.patch.aa61fcdc9de9@nixpkgs.nixlore.dev>
In-Reply-To: <6204@nixpkgs.nixlore.dev>
References: <6204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6204/commits/aa61fcdc9de94acc70a0970a80c5e4d431f894f1
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/.gitignore b/.gitignore
index 337672a92dd7..6eb9cd95719b 100644
--- a/.gitignore
+++ b/.gitignore
@@ -9,9 +9,10 @@ result-*
 /doc/manual.html
 /doc/manual.pdf
 .version-suffix
+tags
 
 .DS_Store
 
 /pkgs/applications/kde-apps-*/tmp/
 /pkgs/development/libraries/kde-frameworks-*/tmp/
-/pkgs/desktops/plasma-*/tmp/
\ No newline at end of file
+/pkgs/desktops/plasma-*/tmp/
