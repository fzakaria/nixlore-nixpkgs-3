From: "Bernardo Meurer" <meurerbernardo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] mailchimp: update homepage
Date: Thu, 23 Jan 2020 17:22:49 +0000
Message-ID: <78375.patch.67ec0a0ee3dd@nixpkgs.nixlore.dev>
In-Reply-To: <78375@nixpkgs.nixlore.dev>
References: <78375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78375/commits/67ec0a0ee3dd0eaaa3c2f29fa8abebd1ddb3d4de
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mailchimp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mailchimp/default.nix b/pkgs/development/python-modules/mailchimp/default.nix
index b9640a4ab5d5..1a3a09f06c6a 100644
--- a/pkgs/development/python-modules/mailchimp/default.nix
+++ b/pkgs/development/python-modules/mailchimp/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
 
   meta = with stdenv.lib; {
     description = "A CLI client and Python API library for the MailChimp email platform";
-    homepage = "http://apidocs.mailchimp.com/api/2.0/";
+    homepage = https://mailchimp.com/developer;
     license = licenses.mit;
   };
 
