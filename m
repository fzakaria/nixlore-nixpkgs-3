From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xmlcopyeditor: fixup
Date: Sat, 07 Apr 2018 11:12:02 +0000
Message-ID: <38545.patch.9d959575e2ea@nixpkgs.nixlore.dev>
In-Reply-To: <38545@nixpkgs.nixlore.dev>
References: <38545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38545/commits/9d959575e2ea3cea0b5f2f5e4866a4ba826c27ea
X-GitHub-Login: candeira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bd8a1558af23..2c8c401eaf5a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18690,10 +18690,7 @@ with pkgs;
 
   xmacro = callPackage ../tools/X11/xmacro { };
 
-  xmlcopyeditor = callPackage ../applications/editors/xmlcopyeditor {
-    libxml = libxml2;
-    wxwidgets = wxGTK;
-  };
+  xmlcopyeditor = callPackage ../applications/editors/xmlcopyeditor { };
 
   xmove = callPackage ../applications/misc/xmove { };
 
