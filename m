From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-agent-acp: 0.117.1 -> 0.120.1
Date: Sun, 27 Dec 2026 03:51:57 +0000
Message-ID: <607885.patch.eea6ca85a334@nixpkgs.nixlore.dev>
In-Reply-To: <607885@nixpkgs.nixlore.dev>
References: <607885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607885/commits/eea6ca85a334814411e28716ff62b3e66fac388f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-agent-acp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/claude-agent-acp/package.nix b/pkgs/by-name/cl/claude-agent-acp/package.nix
index 0418214856bb..dee2545dd1e9 100644
--- a/pkgs/by-name/cl/claude-agent-acp/package.nix
+++ b/pkgs/by-name/cl/claude-agent-acp/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "claude-agent-acp";
-  version = "0.117.1";
+  version = "0.120.1";
 
   src = fetchFromGitHub {
     owner = "agentclientprotocol";
     repo = "claude-agent-acp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TjcMEDBRW1gcjaR7PR0O/23Xca3tp7MgCxaiQJi0I+E=";
+    hash = "sha256-bTn1X6EelsB0ahQvMRpEBihzNZMAx/fP5Jq8osn2a8I=";
   };
 
-  npmDepsHash = "sha256-gAWu0qZbMyNdBb1tTWao/wLGC6Iv5cYg8ZojypIlNAY=";
+  npmDepsHash = "sha256-StosJhsAKrBK3enCeNrgmZbA6tsZ4aZtGJGnz0/Smu0=";
 
   nativeBuildInputs = [ makeWrapper ];
 
