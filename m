From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-monitor: 4.0.0 -> 4.0.2
Date: Thu, 17 Dec 2026 15:01:11 +0000
Message-ID: <603806.patch.7f9c7843e381@nixpkgs.nixlore.dev>
In-Reply-To: <603806@nixpkgs.nixlore.dev>
References: <603806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603806/commits/7f9c7843e381ace6751225c6d2e21d9c1ec64d51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-monitor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/claude-monitor/package.nix b/pkgs/by-name/cl/claude-monitor/package.nix
index 3cff1c73bc1e..6599409462a1 100644
--- a/pkgs/by-name/cl/claude-monitor/package.nix
+++ b/pkgs/by-name/cl/claude-monitor/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "claude-monitor";
-  version = "4.0.0";
+  version = "4.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Maciek-roboblog";
     repo = "Claude-Code-Usage-Monitor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-f/g8OygQYYfZqboTNePwCW3OxcH/wlvsHvL8Cv+iyCU=";
+    hash = "sha256-lRd760fHWFwyV3bugE60ead1VR5uI6tkwW8Sb4iJeLw=";
   };
 
   build-system = with python3Packages; [ setuptools ];
