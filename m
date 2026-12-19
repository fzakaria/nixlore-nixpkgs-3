From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] claude-agent-acp: 0.117.0 -> 0.117.1
Date: Sat, 19 Dec 2026 09:39:09 +0000
Message-ID: <604580.patch.e53bf73e60e1@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/e53bf73e60e12c8ddd8fb6d8cf57644b80d4537b
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-agent-acp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/claude-agent-acp/package.nix b/pkgs/by-name/cl/claude-agent-acp/package.nix
index a560cf825fc2..0418214856bb 100644
--- a/pkgs/by-name/cl/claude-agent-acp/package.nix
+++ b/pkgs/by-name/cl/claude-agent-acp/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "claude-agent-acp";
-  version = "0.117.0";
+  version = "0.117.1";
 
   src = fetchFromGitHub {
     owner = "agentclientprotocol";
     repo = "claude-agent-acp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CCNuUe7av+JAun+/i2Y5xOg2ADlFt2OLyCyBY20DNMA=";
+    hash = "sha256-TjcMEDBRW1gcjaR7PR0O/23Xca3tp7MgCxaiQJi0I+E=";
   };
 
-  npmDepsHash = "sha256-H6XaPbOcodXTbynxehonY4zoyR/+Icf/3BR4cylrsco=";
+  npmDepsHash = "sha256-gAWu0qZbMyNdBb1tTWao/wLGC6Iv5cYg8ZojypIlNAY=";
 
   nativeBuildInputs = [ makeWrapper ];
 
