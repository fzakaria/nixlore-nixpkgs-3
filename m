From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/22] python3Packages.langchain-groq: 1.2.0 -> 1.2.1
Date: Tue, 22 Dec 2026 23:11:31 +0000
Message-ID: <606194.patch.4ce46b5a4ba6@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194/commits/4ce46b5a4ba6eddf01482db4185c209ac215f140
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222231131.UR9CH7qpkUWev_rXzNcfUJ19qLWwA8GoQ9iqfA2oE0g@z>

---
 pkgs/development/python-modules/langchain-groq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-groq/default.nix b/pkgs/development/python-modules/langchain-groq/default.nix
index fab21dffc100..121c5ef4739a 100644
--- a/pkgs/development/python-modules/langchain-groq/default.nix
+++ b/pkgs/development/python-modules/langchain-groq/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-groq";
-  version = "1.2.0";
+  version = "1.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-groq==${finalAttrs.version}";
-    hash = "sha256-X975QCjzxa8yaAkSdFEOoHJsUHHa46aif1hMYIO3Ub0=";
+    hash = "sha256-9pFtmSgEEuFDe1BQB8/5Hg61cobsMiHNYGSh7xhhRVo=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/partners/groq";
