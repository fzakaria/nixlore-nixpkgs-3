From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nodejs: 9.11.1 -> 9.11.2
Date: Sat, 16 Jun 2018 02:37:48 +0000
Message-ID: <42089.patch.f6422928e9e8@nixpkgs.nixlore.dev>
In-Reply-To: <42089@nixpkgs.nixlore.dev>
References: <42089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42089/commits/f6422928e9e8e1ffaac93e517cc5dbe6c6a4f153
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v9.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v9.nix b/pkgs/development/web/nodejs/v9.nix
index f6f8aa8d1ab0..117ca7749871 100644
--- a/pkgs/development/web/nodejs/v9.nix
+++ b/pkgs/development/web/nodejs/v9.nix
@@ -5,7 +5,7 @@ let
 in
   buildNodejs {
     inherit enableNpm;
-    version = "9.11.1";
-    sha256 = "0k4xkcymf4y3k2bxjryb2lj97bxnng75x7a77i2wgx94749kvp13";
+    version = "9.11.2";
+    sha256 = "04y2dnbf6jl8j0ykfkdwhir09h274d13k843d7lqfz3bgyn4wj06";
     patches = lib.optionals stdenv.isDarwin [ ./no-xcode-v7.patch ];
   }
