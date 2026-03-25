From: "Sergey Silaev" <hello@8am.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.punq: sort package registration
Date: Wed, 25 Mar 2026 11:51:15 +0000
Message-ID: <503348.patch.b062011a55f1@nixpkgs.nixlore.dev>
In-Reply-To: <503348@nixpkgs.nixlore.dev>
References: <503348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503348/commits/b062011a55f15f3ad6d7ce539ca30047d3cdcdcc
X-GitHub-Login: sesav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260325115115.1HIOzC7UQNGExMkrizeBGPcRaBGEzzZjVO7YegvgA60@z>

Assisted-by: Codex (OpenAI GPT-6.2 Astra)
---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c260a6860472..36bc582a360b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14523,10 +14523,10 @@ self: super: with self; {
 
   pulumiverse-talos = callPackage pkgs.pulumiPackages.pulumiverse-talos.sdks.python.override { };
 
-  puppetparser = callPackage ../development/python-modules/puppetparser { };
-
   punq = callPackage ../development/python-modules/punq { };
 
+  puppetparser = callPackage ../development/python-modules/puppetparser { };
+
   pure-cdb = callPackage ../development/python-modules/pure-cdb { };
 
   pure-eval = callPackage ../development/python-modules/pure-eval { };
