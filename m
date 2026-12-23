From: "Sanjeev Kumar" <sanjeevkumar_s@srmap.edu.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kamel: set package maintainer
Date: Wed, 23 Dec 2026 05:09:57 +0000
Message-ID: <606277.patch.33e3f6a67005@nixpkgs.nixlore.dev>
In-Reply-To: <606277@nixpkgs.nixlore.dev>
References: <606277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606277/commits/33e3f6a67005e7919d38a4b77c5271e2f8a2382d
X-GitHub-Login: knockknock10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223050957.KXsuSVe2mC9Q8T9sDtRB_VLaKRg1J6SPlOcYOWViG20@z>

Assisted-by: ChatGPT (GPT-6.2)
---
 pkgs/by-name/ka/kamel/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kamel/package.nix b/pkgs/by-name/ka/kamel/package.nix
index bbc0bf55cb90..3ef8492d8699 100644
--- a/pkgs/by-name/ka/kamel/package.nix
+++ b/pkgs/by-name/ka/kamel/package.nix
@@ -39,6 +39,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/apache/camel-k/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     mainProgram = "kamel";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.knockknock10 ];
   };
 })
