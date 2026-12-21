From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kor: 0.7.2 -> 0.8.0
Date: Mon, 21 Dec 2026 16:19:44 +0000
Message-ID: <605603.patch.65dd63f92bd6@nixpkgs.nixlore.dev>
In-Reply-To: <605603@nixpkgs.nixlore.dev>
References: <605603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605603/commits/65dd63f92bd6e2eb93cabb5e0006a1c58c61a7e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221161944.TJqjrw0gnSBiYF7S-cCYmPbwx4roL6cz4ocsbnRjPT8@z>

---
 pkgs/by-name/ko/kor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/kor/package.nix b/pkgs/by-name/ko/kor/package.nix
index d7eb22fbfe8e..8471c22e6d09 100644
--- a/pkgs/by-name/ko/kor/package.nix
+++ b/pkgs/by-name/ko/kor/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kor";
-  version = "0.7.2";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "yonahd";
     repo = "kor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7PgyqwyzgTpaxja4fAgltpxCa+vNkv4mvTA81J2aK80=";
+    hash = "sha256-Cj2O0cHNaFW8LFwC7FCGg7Y6gkV7QVPuB1LyIPOATgg=";
   };
 
-  vendorHash = "sha256-XPqYpNiUv1I3Ghj4UKyE6TJVaTVHXq/+JXt7A5uXDPI=";
+  vendorHash = "sha256-KaKIp8x1M37pHtvXd79QMkTcj6xJulUcn6Sxk/y/GKM=";
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
