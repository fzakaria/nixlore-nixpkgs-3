From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] prometheus-fritzbox-exporter: fix version
Date: Thu, 24 Dec 2026 09:07:38 +0000
Message-ID: <606823.patch.398d5d25e9ad@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/398d5d25e9ad9d870c0135f6cd99affa0e3b5e4b
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-fritzbox-exporter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prometheus-fritzbox-exporter/package.nix b/pkgs/by-name/pr/prometheus-fritzbox-exporter/package.nix
index bd4f72c9e029..2e05d736c26f 100644
--- a/pkgs/by-name/pr/prometheus-fritzbox-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-fritzbox-exporter/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule {
   pname = "fritzbox-exporter";
-  version = "unstable-2021-04-13";
+  version = "1.0-unstable-2021-04-13";
 
   src = fetchFromGitHub {
     rev = "fd36539bd7db191b3734e17934b5f1e78e4e9829";
