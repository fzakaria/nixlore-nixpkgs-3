From: "Jan Suchomel" <jansuchomel@gmx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode: fix .desktop file
Date: Mon, 16 Jan 2017 09:16:31 +0000
Message-ID: <21921.patch.a6e183b42efa@nixpkgs.nixlore.dev>
In-Reply-To: <21921@nixpkgs.nixlore.dev>
References: <21921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21921/commits/a6e183b42efa1c70eaca87b47408bc505ec0801d
X-GitHub-Login: jansuchomel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/default.nix b/pkgs/applications/editors/vscode/default.nix
index a5f030bcc1f4..97fc30c237c7 100644
--- a/pkgs/applications/editors/vscode/default.nix
+++ b/pkgs/applications/editors/vscode/default.nix
@@ -34,10 +34,7 @@ in
       name = "code";
       exec = "code";
       icon = "code";
-      comment = ''
-        Code editor redefined and optimized for building and debugging modern
-        web and cloud applications
-      '';
+      comment = "Code editor redefined and optimized for building and debugging modern web and cloud applications";
       desktopName = "Visual Studio Code";
       genericName = "Text Editor";
       categories = "GNOME;GTK;Utility;TextEditor;Development;";
