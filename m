From: "PanAeon" <vitalii.voloshyn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] foobar
Date: Fri, 08 Sep 2017 16:03:55 +0000
Message-ID: <29123.patch.3c14f559406d@nixpkgs.nixlore.dev>
In-Reply-To: <29123@nixpkgs.nixlore.dev>
References: <29123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29123/commits/3c14f559406df7f352a48fb70eb677bc7d49adf6
X-GitHub-Login: PanAeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/skypeforlinux/default.nix  | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
index e07c356d1c59..7ccd87870846 100644
--- a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
+++ b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
@@ -114,9 +114,10 @@ in {
     sha256 = "1r65qlsjwp0n0fmlhvbp71h03b3x73r26jk9f4q687sjqnzmkvcr";
   };
 
+
   skypeforlinux_8_x = skype {
-    version = "8.9.76.64297";
-    sha256 = "19w3zycq8pib1iikrll5alqy0db7v4wvc0njhd6790spcy6y4chr";
+    version = "8.12.76.7";
+    sha256 = "12kv1y5cx7d19kdjmcxi4psshamy1llgd6885i5ca5pfrv4p4bm9";
   };
 }
      
