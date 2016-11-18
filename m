From: "sternenseemann" <git@lukasepple.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocaml-x509: set mininimum supported ocaml version
Date: Fri, 18 Nov 2016 13:15:40 +0000
Message-ID: <20526.patch.5cc3f16f3959@nixpkgs.nixlore.dev>
In-Reply-To: <20526@nixpkgs.nixlore.dev>
References: <20526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20526/commits/5cc3f16f3959bb89b2a2987a1d74db6b6e8871c8
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/x509/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/x509/default.nix b/pkgs/development/ocaml-modules/x509/default.nix
index bca266d5fee1..ab82f6abdcbb 100644
--- a/pkgs/development/ocaml-modules/x509/default.nix
+++ b/pkgs/development/ocaml-modules/x509/default.nix
@@ -4,6 +4,8 @@ buildOcaml rec {
   name = "x509";
   version = "0.5.3";
 
+  mininimumSupportedOcamlVersion = "4.02";
+
   src = fetchFromGitHub {
     owner  = "mirleft";
     repo   = "ocaml-x509";
