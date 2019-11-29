From: "Enteee" <ducksource@duckpond.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply suggestions from code review
Date: Fri, 29 Nov 2019 18:00:08 +0000
Message-ID: <74657.patch.5358f239ccda@nixpkgs.nixlore.dev>
In-Reply-To: <74657@nixpkgs.nixlore.dev>
References: <74657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74657/commits/5358f239ccda85a84403be7fee0432a745f44f54
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Doron Behar <doron.behar@gmail.com>
---
 pkgs/applications/office/rmapi/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/office/rmapi/default.nix b/pkgs/applications/office/rmapi/default.nix
index ee7104434b6f..6e6a2145be6c 100644
--- a/pkgs/applications/office/rmapi/default.nix
+++ b/pkgs/applications/office/rmapi/default.nix
@@ -6,8 +6,7 @@ let
 
   repo = fetchFromGitHub {
     owner = "juruen";
-    rev = "tags/v${version}";
-
+    rev = "v${version}";
     repo = pname;
     sha256 = "0m51gmrsdwasrlamg70186f22lb21pw79vkrqr13iqg2cszdlrva";
   };
