From: "Tuomas Tynkkynen" <tuomas.tynkkynen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] TEST CHANGE PLEASE IGNORE
Date: Mon, 14 Aug 2017 20:10:45 +0000
Message-ID: <28271.patch.61ade946ac7a@nixpkgs.nixlore.dev>
In-Reply-To: <28271@nixpkgs.nixlore.dev>
References: <28271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28271/commits/61ade946ac7ad3a2e83b92b28440224faef87c87
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/hello/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/hello/default.nix b/pkgs/applications/misc/hello/default.nix
index 8a31c591b29b..f407d4aa053b 100644
--- a/pkgs/applications/misc/hello/default.nix
+++ b/pkgs/applications/misc/hello/default.nix
@@ -7,6 +7,7 @@ stdenv.mkDerivation rec {
     url = "mirror://gnu/hello/${name}.tar.gz";
     sha256 = "0ssi1wpaf7plaswqqjwigppsg5fyh99vdlb9kzl7c9lng89ndq1i";
   };
+  foo = "bar";
 
   doCheck = true;
 
