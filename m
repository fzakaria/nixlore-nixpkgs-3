From: "Gus" <58223632+thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] csharprepl: add thegu5 to maintainers
Date: Sun, 27 Dec 2026 21:36:42 +0000
Message-ID: <608232.patch.e62de9f07c52@nixpkgs.nixlore.dev>
In-Reply-To: <608232@nixpkgs.nixlore.dev>
References: <608232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608232/commits/e62de9f07c5204a17625914c484b107dfb4326f2
X-GitHub-Login: thegu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csharprepl/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cs/csharprepl/package.nix b/pkgs/by-name/cs/csharprepl/package.nix
index 41d917ef01d8..9c8ca7be1c89 100644
--- a/pkgs/by-name/cs/csharprepl/package.nix
+++ b/pkgs/by-name/cs/csharprepl/package.nix
@@ -21,7 +21,10 @@ buildDotnetGlobalTool {
     changelog = "https://github.com/waf/CSharpRepl/blob/main/CHANGELOG.md";
     license = lib.licenses.mpl20;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ _4evy ];
+    maintainers = with lib.maintainers; [
+      _4evy
+      thegu5
+    ];
     mainProgram = "csharprepl";
   };
 }
