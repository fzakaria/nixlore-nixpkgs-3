From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aurelia: add iedame to maintainers
Date: Sat, 02 Jan 2027 14:47:35 +0000
Message-ID: <610646.patch.617b96d74e0e@nixpkgs.nixlore.dev>
In-Reply-To: <610646@nixpkgs.nixlore.dev>
References: <610646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610646/commits/617b96d74e0eed2cd1515c0285b6219c7ce87714
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/aurelia/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/aurelia/package.nix b/pkgs/by-name/au/aurelia/package.nix
index 24cda3a6b361..85db30b9d4f8 100644
--- a/pkgs/by-name/au/aurelia/package.nix
+++ b/pkgs/by-name/au/aurelia/package.nix
@@ -63,7 +63,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/Drackrath/Aurelia";
     changelog = "https://github.com/Drackrath/Aurelia/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ keenanweaver ];
+    maintainers = with lib.maintainers; [
+      keenanweaver
+      iedame
+    ];
     platforms = lib.platforms.unix;
     mainProgram = "aurelia";
   };
