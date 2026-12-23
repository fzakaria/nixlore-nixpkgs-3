From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.planta: 1.6.0 -> 1.6.1
Date: Wed, 23 Dec 2026 12:31:08 +0000
Message-ID: <606388.patch.5eb675494ad5@nixpkgs.nixlore.dev>
In-Reply-To: <606388@nixpkgs.nixlore.dev>
References: <606388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606388/commits/5eb675494ad51a0c1a172fd7914f84fe0f79eea6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223123108.1RYhunEtIzIN4vZKYvSTzqsLeuhQtZHWVCvcxGRKd3g@z>

---
 .../home-assistant/custom-components/planta/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/planta/package.nix b/pkgs/servers/home-assistant/custom-components/planta/package.nix
index 5ebf5660d97d..2464a56a3b2e 100644
--- a/pkgs/servers/home-assistant/custom-components/planta/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/planta/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "natekspencer";
   domain = "planta";
-  version = "1.6.0";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "ha-planta";
     tag = finalAttrs.version;
-    hash = "sha256-ul7FjtEd4+rLQdRohLb4JEMVMyEXttenreYcmCpUvuI=";
+    hash = "sha256-eprd5FfJjJEvQD9I3X3LEz/ZjDWQpu271s5SfuLD6eM=";
   };
 
   postPatch = ''
