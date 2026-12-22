From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exa-agent-skills: 2026.12.10-0b6a56f -> 2026.12.22-0912650
Date: Tue, 22 Dec 2026 07:22:02 +0000
Message-ID: <605886.patch.22f505a95f95@nixpkgs.nixlore.dev>
In-Reply-To: <605886@nixpkgs.nixlore.dev>
References: <605886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605886/commits/22f505a95f95f07f590b47411e98c470777ad404
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exa-agent-skills/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exa-agent-skills/package.nix b/pkgs/by-name/ex/exa-agent-skills/package.nix
index 6a034ccea704..c25f78790f7a 100644
--- a/pkgs/by-name/ex/exa-agent-skills/package.nix
+++ b/pkgs/by-name/ex/exa-agent-skills/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "exa-agent-skills";
-  version = "2026.12.10-0b6a56f";
+  version = "2026.12.22-0912650";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -16,7 +16,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "exa-labs";
     repo = "agent-skills";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VXxedh489YEXGoRXmeng8EiXlc8k67veu9w5hlKj/w4=";
+    hash = "sha256-VFZJHOdfLddIwWzJ6CTCLwk7egJtAObZL8NYhTaUITo=";
   };
 
   nativeBuildInputs = [ installAgentSkills ];
