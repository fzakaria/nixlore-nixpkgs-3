From: "Robert Glossop" <robgssp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freerdpUnstable: 1.2.0 -> 2.0
Date: Mon, 12 Sep 2016 16:30:02 +0000
Message-ID: <18542.patch.54900180343e@nixpkgs.nixlore.dev>
In-Reply-To: <18542@nixpkgs.nixlore.dev>
References: <18542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18542/commits/54900180343eee7b87b4186f1179a568460514da
X-GitHub-Login: robgssp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/remote/freerdp/unstable.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/remote/freerdp/unstable.nix b/pkgs/applications/networking/remote/freerdp/unstable.nix
index cc6ec9bd2315..033f867f99c2 100644
--- a/pkgs/applications/networking/remote/freerdp/unstable.nix
+++ b/pkgs/applications/networking/remote/freerdp/unstable.nix
@@ -6,13 +6,13 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "freerdp-1.2.0-beta1";
+  name = "freerdp-2.0-dev";
 
   src = fetchFromGitHub {
     owner = "FreeRDP";
     repo = "FreeRDP";
-    rev = "1.2.0-beta1+android7";
-    sha256 = "08nn18jydblrif1qs92pakzd3ww7inr0i378ssn1bjp09lm1bkk0";
+    rev = "1855e36179fb197e713d41c4ef93e19cf1f0be2f";
+    sha256 = "1lydkh6by0sjy6dl57bzg7c11ccyp24s80pwxw9h5kmxkbw6mx5q";
   };
 
   patches = [
