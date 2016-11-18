From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/26] Make akonadiconsole available to the user
Date: Fri, 18 Nov 2016 14:37:36 +0000
Message-ID: <20531.patch.327c7060148e@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531/commits/327c7060148edfa71bfb9c725f85817af9f62450
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/applications/akonadi.nix | 1 -
 pkgs/desktops/kde-5/applications/kdepim.nix  | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/kde-5/applications/akonadi.nix b/pkgs/desktops/kde-5/applications/akonadi.nix
index 8542b1254df7..f20d3abb2cb8 100644
--- a/pkgs/desktops/kde-5/applications/akonadi.nix
+++ b/pkgs/desktops/kde-5/applications/akonadi.nix
@@ -42,7 +42,6 @@ kdeWrapper unwrapped
     "bin/akonadi_agent_server"
     "bin/akonadi_control"
     "bin/akonadi_rds"
-    "bin/akonadiconsole"
     "bin/akonadictl"
     "bin/akonadiserver"
     "bin/asapcat"
diff --git a/pkgs/desktops/kde-5/applications/kdepim.nix b/pkgs/desktops/kde-5/applications/kdepim.nix
index 3c39b2fa4084..5b28e2e411ed 100644
--- a/pkgs/desktops/kde-5/applications/kdepim.nix
+++ b/pkgs/desktops/kde-5/applications/kdepim.nix
@@ -152,6 +152,7 @@ kdeWrapper unwrapped
     "bin/kontact"
     "bin/korganizer"
     "bin/sieveeditor"
+    "bin/akonadiconsole"
   ];
   paths = [ kdepim-runtime ];
 }
