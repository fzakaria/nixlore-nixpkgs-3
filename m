From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] python3Packages.mypy-boto3-connectcampaigns: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:18 +0000
Message-ID: <602713.patch.231e0fa57cc5@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/231e0fa57cc5cb5d2318205e23416e1f23958c9f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 4c833fd59e08..53718286ab04 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -343,8 +343,8 @@ in
       "sha256-FtqAS/irw97dmPum49saNJWL7upnEyBGF/PW/sXjUe8=";
 
   mypy-boto3-connectcampaigns =
-    buildMypyBoto3Package "connectcampaigns" "1.44.0"
-      "sha256-oMkYi9sdfVRKku+v9dLckwviD7yHl8Pg6oAL1Z9QZnM=";
+    buildMypyBoto3Package "connectcampaigns" "1.45.0"
+      "sha256-LZahg9N2A8WxqwAITxGeKaHAKazSMvtAVm7LM0Qi2Ng=";
 
   mypy-boto3-connectcases =
     buildMypyBoto3Package "connectcases" "1.44.7"
