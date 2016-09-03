From: "Jinjing Wang" <nfjinjing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadowsocks-libev: 2.4.8 -> 2.5.0
Date: Sat, 03 Sep 2016 07:52:59 +0000
Message-ID: <18246.patch.3b45449f694b@nixpkgs.nixlore.dev>
In-Reply-To: <18246@nixpkgs.nixlore.dev>
References: <18246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18246/commits/3b45449f694b2f36099c0e755d3c1bbedc155504
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/shadowsocks-libev/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/shadowsocks-libev/default.nix b/pkgs/tools/networking/shadowsocks-libev/default.nix
index 74ae4f808a9c..0ac8dca770af 100644
--- a/pkgs/tools/networking/shadowsocks-libev/default.nix
+++ b/pkgs/tools/networking/shadowsocks-libev/default.nix
@@ -15,8 +15,8 @@
 
 let
 
-  version = "2.4.8";
-  sha256 = "af3fc3be50fb24dfd1aed8ce34d2d13448735f6181269f54f4860438a1838472";
+  version = "2.5.0";
+  sha256 = "6841e0efa1c01caef5a827f463ee304dc9e48fb4751cc9256316df5ab4490ae0";
 
 in
 
