From: "Evan Stoll" <evan.stoll@rjginc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pkgs/top-level/python-packages.nix: Remove trailing whitespace
Date: Thu, 07 Nov 2019 19:23:01 +0000
Message-ID: <72994.patch.1efdff1cb1bd@nixpkgs.nixlore.dev>
In-Reply-To: <72994@nixpkgs.nixlore.dev>
References: <72994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72994/commits/1efdff1cb1bddfd73a84cf368a11cb553151ef3c
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9cf887027d8b..206f2772cd35 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1537,7 +1537,7 @@ in {
   sanic-auth = callPackage ../development/python-modules/sanic-auth { };
 
   sapi-python-client = callPackage ../development/python-modules/sapi-python-client { };
-  
+
   sclack = callPackage ../development/python-modules/sclack { };
 
   seekpath = callPackage ../development/python-modules/seekpath { };
