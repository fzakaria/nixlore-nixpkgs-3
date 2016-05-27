From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] fixup! google_api_python_client: 1.2 -> 1.5.1
Date: Fri, 27 May 2016 13:08:15 +0000
Message-ID: <15753.patch.11867f0605b9@nixpkgs.nixlore.dev>
In-Reply-To: <15753@nixpkgs.nixlore.dev>
References: <15753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15753/commits/11867f0605b97966b71862ca94b800e6a0d1b2b3
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 809c87d37979..2736399634e5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10481,7 +10481,7 @@ in modules // {
 
     propagatedBuildInputs = with self; [ httplib2 uritemplate oauth2client simplejson ];
 
-    buildInputs = with self; [ unittest2 mock google ];
+    buildInputs = with self; [ unittest2 mock google_appengine ];
 
     meta = {
       description = "The core Python library for accessing Google APIs";
