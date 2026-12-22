From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/22] python3Packages.langchain-deepseek: 1.2.0 -> 1.2.1
Date: Tue, 22 Dec 2026 23:11:29 +0000
Message-ID: <606194.patch.7712c1a629f2@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194/commits/7712c1a629f2008ea4521722b9c4a9a9d1108d68
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222231129.1CBvCsS769FLJ1tmvso4diL1TbVJeoffVK8F2-zOXS4@z>

---
 .../development/python-modules/langchain-deepseek/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-deepseek/default.nix b/pkgs/development/python-modules/langchain-deepseek/default.nix
index bc61c5f8fa42..5afc75aa9d62 100644
--- a/pkgs/development/python-modules/langchain-deepseek/default.nix
+++ b/pkgs/development/python-modules/langchain-deepseek/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-deepseek";
-  version = "1.2.0";
+  version = "1.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-deepseek==${finalAttrs.version}";
-    hash = "sha256-VRH+ugYi2tQVdl8/c5LR97PxEK85qr7DqXuGGPrSzvY=";
+    hash = "sha256-9pFtmSgEEuFDe1BQB8/5Hg61cobsMiHNYGSh7xhhRVo=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/partners/deepseek";
