From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcstatus: 15.0.1 -> 15.0.2
Date: Tue, 29 Dec 2026 18:14:47 +0000
Message-ID: <609047.patch.f3894fb9e671@nixpkgs.nixlore.dev>
In-Reply-To: <609047@nixpkgs.nixlore.dev>
References: <609047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609047/commits/f3894fb9e671256d554bf91b6d10bd1e2a3a8113
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229181447.6_8nJ5hmeuxVofdFh8T6R43QNsSJa4q5DDoIcwp3vWY@z>

---
 pkgs/development/python-modules/mcstatus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mcstatus/default.nix b/pkgs/development/python-modules/mcstatus/default.nix
index 453663267793..f8e537c3a7c2 100644
--- a/pkgs/development/python-modules/mcstatus/default.nix
+++ b/pkgs/development/python-modules/mcstatus/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mcstatus";
-  version = "15.0.1";
+  version = "15.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "py-mine";
     repo = "mcstatus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sqWWj47zBhu16W+iFLiLjW0CyzHeelS3le4iqZ3rrc4=";
+    hash = "sha256-8wHmXcpJFI2tdYgvHnW1CJBU3FV62M3rL5Uf/9cEtsA=";
   };
 
   build-system = [
