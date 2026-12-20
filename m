From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] source2viewer-cli: add iedame to maintainers
Date: Sun, 20 Dec 2026 07:29:26 +0000
Message-ID: <604962.patch.d7b22eaed76a@nixpkgs.nixlore.dev>
In-Reply-To: <604962@nixpkgs.nixlore.dev>
References: <604962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604962/commits/d7b22eaed76a772919a22774f22978a19a674de1
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/so/source2viewer-cli/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/source2viewer-cli/package.nix b/pkgs/by-name/so/source2viewer-cli/package.nix
index ec25bdd14a3e..1dd2d3fa5197 100644
--- a/pkgs/by-name/so/source2viewer-cli/package.nix
+++ b/pkgs/by-name/so/source2viewer-cli/package.nix
@@ -44,6 +44,9 @@ buildDotnetModule (finalAttrs: {
     license = lib.licenses.mit;
     mainProgram = "Source2Viewer-CLI";
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ cr0n ];
+    maintainers = with lib.maintainers; [
+      cr0n
+      iedame
+    ];
   };
 })
