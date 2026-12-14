From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samrewritten: 1.6.6 -> 1.6.8
Date: Mon, 14 Dec 2026 11:13:32 +0000
Message-ID: <602283.patch.f97784bf31fe@nixpkgs.nixlore.dev>
In-Reply-To: <602283@nixpkgs.nixlore.dev>
References: <602283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602283/commits/f97784bf31fe5bd8081f69fcada5407a14921ac9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/samrewritten/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/samrewritten/package.nix b/pkgs/by-name/sa/samrewritten/package.nix
index 5246fb1e4aa5..5ddde76aa4ee 100644
--- a/pkgs/by-name/sa/samrewritten/package.nix
+++ b/pkgs/by-name/sa/samrewritten/package.nix
@@ -15,16 +15,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "samrewritten";
-  version = "1.6.6";
+  version = "1.6.8";
 
   src = fetchFromGitHub {
     owner = "PaulCombal";
     repo = "SamRewritten";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bEQSXXyQM5RT3fQO9vvS6zPyAb7ZwgsbUhr07G3XjV0=";
+    hash = "sha256-XL6HMGNmVj0izf+sulVQy7C5TxMGAcfpFnlGMuEFtao=";
   };
 
-  cargoHash = "sha256-Sw7FrHG0O18Sv37cGpIW4Gxv2TleuVWxyGvvKQpLTMk=";
+  cargoHash = "sha256-RQXfSv1oSMmUxntk6DxgAXwqj7cOqZ/T1QU4AGt6Rn8=";
 
   # Tests require network access and a running Steam client. Skipping.
   doCheck = false;
