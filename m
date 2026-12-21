From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tkey-verification: 1.0.0 -> 1.1.0
Date: Mon, 21 Dec 2026 13:03:19 +0000
Message-ID: <605520.patch.fbfa5efa2107@nixpkgs.nixlore.dev>
In-Reply-To: <605520@nixpkgs.nixlore.dev>
References: <605520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605520/commits/fbfa5efa21078213bd5c420d9ba1885d9c8fd54f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tk/tkey-verification/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tk/tkey-verification/package.nix b/pkgs/by-name/tk/tkey-verification/package.nix
index e2cca4bd5959..2cd4a8aa184e 100644
--- a/pkgs/by-name/tk/tkey-verification/package.nix
+++ b/pkgs/by-name/tk/tkey-verification/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "tkey-verification";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "tillitis";
     repo = "tkey-verification";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WoV0AsMWMupRW+rJpsD28zGdASzeqQmIu9OGvFNcSW4=";
+    hash = "sha256-1j3LoINe3g0DcSvSUXGjlBlYgJZLM6JMntS5ldI/d2k=";
   };
 
   vendorHash = "sha256-ikCn68wh+46KCEAHjlt7ATrIcPyIpL/WwR0b0rfdWfY=";
