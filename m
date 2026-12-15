From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] python3Packages.mypy-boto3-elb: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:52 +0000
Message-ID: <602713.patch.b7add6d99f93@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/b7add6d99f93af60b6ba77c899c0549904c8b41f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 47321aa13c96..fd62b8ebb5fe 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -487,8 +487,8 @@ in
       "sha256-6fH7Mf2p9tYmendYBCHXKo+6NKkRP2j2ofLTrkxlrtU=";
 
   mypy-boto3-elb =
-    buildMypyBoto3Package "elb" "1.44.0"
-      "sha256-8RIRHfVRtNpwN4FGXFPZ1eVgBIAHsRdEpSoxhHa1kWQ=";
+    buildMypyBoto3Package "elb" "1.45.0"
+      "sha256-mdVmJm1yEgXqXYeK3Xputa7mISLBEcpBwmVPd7jp7To=";
 
   mypy-boto3-elbv2 =
     buildMypyBoto3Package "elbv2" "1.44.23"
