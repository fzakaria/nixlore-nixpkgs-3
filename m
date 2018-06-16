From: "Yuriy Taraday" <yorik.sar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] chromium: 66.0.3359.170 -> 66.0.3359.181
Date: Sat, 16 Jun 2018 12:54:56 +0000
Message-ID: <42101.patch.fcea258c5678@nixpkgs.nixlore.dev>
In-Reply-To: <42101@nixpkgs.nixlore.dev>
References: <42101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42101/commits/fcea258c5678775a59bf91ab81f3711c0404f4af
X-GitHub-Login: dje4321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 272987524abfd20666d9b4979509999419d638ed)
---
 .../networking/browsers/chromium/upstream-info.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/upstream-info.nix b/pkgs/applications/networking/browsers/chromium/upstream-info.nix
index 147e8d33a0e3..bb080a50bebd 100644
--- a/pkgs/applications/networking/browsers/chromium/upstream-info.nix
+++ b/pkgs/applications/networking/browsers/chromium/upstream-info.nix
@@ -11,8 +11,8 @@
     version = "68.0.3423.2";
   };
   stable = {
-    sha256 = "1pki90vnc8amzdwagcsnkwnqnw4k442234x8wfc7cf0rkmjackc6";
-    sha256bin64 = "0a68w4p0dqxal7xh7nlfzsj7yl9xxp1bq3khfnpa3r7r38zbxnpw";
-    version = "66.0.3359.170";
+    sha256 = "06g9m7lxm9g63dcci25dqiglyjxjfy7v05vjhdda4rdk84vngrip";
+    sha256bin64 = "105ds6r6awzhf5sq3nf43b6zb84lb4qbhjnfk3fnxfqvskq3b6r2";
+    version = "66.0.3359.181";
   };
 }
