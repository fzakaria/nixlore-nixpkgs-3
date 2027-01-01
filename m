From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulwark-plugins.gravatar: 1.3.1 -> 1.5.2
Date: Fri, 01 Jan 2027 20:50:40 +0000
Message-ID: <610281.patch.5e83d613f780@nixpkgs.nixlore.dev>
In-Reply-To: <610281@nixpkgs.nixlore.dev>
References: <610281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610281/commits/5e83d613f7808e580016da92bb71b1953a4934d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index a3c55ac1ded8..4a937ab63bad 100644
--- a/pkgs/by-name/bu/bulwark/plugins.nix
+++ b/pkgs/by-name/bu/bulwark/plugins.nix
@@ -112,10 +112,10 @@ in
   });
   gravatar = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-gravatar";
-    version = "1.3.1";
+    version = "1.5.2";
     src = fetchzip {
       url = "https://extensions.bulwarkmail.org/api/v1/bundle/gravatar/${finalAttrs.version}";
-      hash = "sha256-Rz+xgBw4mfQcdGvQnPLrrW5i4nDQYwMt5Y37gZ2WxyE=";
+      hash = "sha256-9vZ7g+jbouuGQA/vzFM1YSRTMCNtzXAZSNBPzHMieO0=";
       extension = "zip";
       stripRoot = false;
     };
