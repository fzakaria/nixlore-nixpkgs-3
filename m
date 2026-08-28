From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] past-time: 0.4.0 -> 0.5.0
Date: Fri, 28 Aug 2026 20:55:08 +0000
Message-ID: <557507.patch.65c314b81fb4@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/65c314b81fb41c41b5ab1e301a784708fcdfd984
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205508.cNrw9_Gnwqw8gB1ZXKUXpXEINhupyuWFm62ItNtyg3s@z>

Diff: https://github.com/fabaff/past-time/compare/0.4.0...0.5.0

Changelog: https://github.com/fabaff/past-time/releases/tag/0.5.0
---
 pkgs/by-name/pa/past-time/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/past-time/package.nix b/pkgs/by-name/pa/past-time/package.nix
index 1441882d7f7e..730c9ff1c6e4 100644
--- a/pkgs/by-name/pa/past-time/package.nix
+++ b/pkgs/by-name/pa/past-time/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "past-time";
-  version = "0.4.0";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fabaff";
     repo = "past-time";
     tag = finalAttrs.version;
-    hash = "sha256-1t43GAcA3Dd5F2xO0JMmq8f5cbmmcO2I7TIGaVa1ebw=";
+    hash = "sha256-35hWP+y4+qQet5zls5tTKkXOn09jSwTP2yBTnR5/fyA=";
   };
 
   build-system = with python3.pkgs; [ poetry-core ];
