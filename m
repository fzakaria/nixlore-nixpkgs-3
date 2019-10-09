From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] ! fixup
Date: Wed, 09 Oct 2019 19:08:55 +0000
Message-ID: <70877.patch.bf0e220f3c09@nixpkgs.nixlore.dev>
In-Reply-To: <70877@nixpkgs.nixlore.dev>
References: <70877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70877/commits/bf0e220f3c091457b7b6c266208655cefc8f55e8
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6bc5099bf2ca..6ec2c01f6f71 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23124,7 +23124,7 @@ in
 
   trimal = callPackage ../applications/science/biology/trimal { };
 
-  truvari = python3Packages.callPackage ../applications/science/biology/truvari { };
+  truvari = callPackage ../applications/science/biology/truvari { };
 
   varscan = callPackage ../applications/science/biology/varscan { };
 
