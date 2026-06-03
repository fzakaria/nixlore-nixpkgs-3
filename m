From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/30] _3llo: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:03:46 +0000
Message-ID: <527421.patch.8255c65483dc@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/8255c65483dcbe34069dbda9b6677a86c5ac913e
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_3/_3llo/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/_3/_3llo/package.nix b/pkgs/by-name/_3/_3llo/package.nix
index 42ea5c65b4b7..7481410394f4 100644
--- a/pkgs/by-name/_3/_3llo/package.nix
+++ b/pkgs/by-name/_3/_3llo/package.nix
@@ -1,10 +1,12 @@
 {
   lib,
   bundlerApp,
+  ruby_3_4,
 }:
 
 bundlerApp {
   pname = "3llo";
+  ruby = ruby_3_4;
 
   gemdir = ./.;
 
