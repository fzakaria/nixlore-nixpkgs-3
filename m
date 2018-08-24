From: "hyper_ch" <gitlab.com@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Flexget: 2.14.9 -> 2.14.18
Date: Fri, 24 Aug 2018 10:11:50 +0000
Message-ID: <45568.patch.ea1b4c7a9689@nixpkgs.nixlore.dev>
In-Reply-To: <45568@nixpkgs.nixlore.dev>
References: <45568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45568/commits/ea1b4c7a9689067d9fde159de8ecc577f3635500
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/flexget/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/flexget/default.nix b/pkgs/applications/networking/flexget/default.nix
index 2ba5213bcc56..53ee46e20606 100644
--- a/pkgs/applications/networking/flexget/default.nix
+++ b/pkgs/applications/networking/flexget/default.nix
@@ -36,7 +36,7 @@ with python'.pkgs;
 
 buildPythonApplication rec {
   pname = "FlexGet";
-  version = "2.14.9";
+  version = "2.14.18";
 
   src = fetchPypi {
     inherit pname version;
