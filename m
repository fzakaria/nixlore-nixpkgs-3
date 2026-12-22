From: "Antonio Spadaro" <9268789+ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/33] unhide-gui: remove tochiaha from maintainers
Date: Tue, 22 Dec 2026 19:13:43 +0000
Message-ID: <606072.patch.dfde255902a8@nixpkgs.nixlore.dev>
In-Reply-To: <606072@nixpkgs.nixlore.dev>
References: <606072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606072/commits/dfde255902a818da84fe9cb4c12950a432746c34
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unhide-gui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unhide-gui/package.nix b/pkgs/by-name/un/unhide-gui/package.nix
index c93a34ea557e..8fad6729a499 100644
--- a/pkgs/by-name/un/unhide-gui/package.nix
+++ b/pkgs/by-name/un/unhide-gui/package.nix
@@ -53,7 +53,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/YJesus/Unhide";
     changelog = "https://github.com/YJesus/Unhide/blob/${finalAttrs.src.rev}/NEWS";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "unhide-gui";
     platforms = lib.platforms.all;
   };
