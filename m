From: "Robin Weber" <weber@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] _3code: describe focus on token efficiency
Date: Wed, 22 Jul 2026 20:45:19 +0000
Message-ID: <544676.patch.553c5124ce2d@nixpkgs.nixlore.dev>
In-Reply-To: <544676@nixpkgs.nixlore.dev>
References: <544676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544676/commits/553c5124ce2d51b10c4113d5c85c0d8c232675c3
X-GitHub-Login: rvveber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260722204519.sRjCbnshOzKTJ8PyIv4WbdWbEfghM7uWMBarQBMO-lk@z>

Describe 3code's focus on reducing token consumption alongside its
terminal interface. Preserve upstream's economic emphasis while naming
the resource being optimized.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/_3/_3code/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/_3/_3code/package.nix b/pkgs/by-name/_3/_3code/package.nix
index 81962fa307c4..4e1ea19a6bec 100644
--- a/pkgs/by-name/_3/_3code/package.nix
+++ b/pkgs/by-name/_3/_3code/package.nix
@@ -59,7 +59,7 @@ buildNimPackage (finalAttrs: {
   );
 
   meta = {
-    description = "Economical coding agent for OpenAI-compatible endpoints";
+    description = "Terminal coding agent focused on token efficiency";
     homepage = "https://3code.capocasa.dev";
     changelog = "https://github.com/capocasa/3code/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
