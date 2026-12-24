From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-script-exporter: 3.3.1 -> 3.3.2
Date: Thu, 24 Dec 2026 02:38:39 +0000
Message-ID: <606751.patch.e6374d517ec2@nixpkgs.nixlore.dev>
In-Reply-To: <606751@nixpkgs.nixlore.dev>
References: <606751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606751/commits/e6374d517ec258598a6dd21a8178339fc2e0ba21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-script-exporter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-script-exporter/package.nix b/pkgs/by-name/pr/prometheus-script-exporter/package.nix
index c04106538579..2ba916d6fb32 100644
--- a/pkgs/by-name/pr/prometheus-script-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-script-exporter/package.nix
@@ -11,13 +11,13 @@ buildGoModule rec {
   '';
 
   pname = "script_exporter";
-  version = "3.3.1";
+  version = "3.3.2";
 
   src = fetchFromGitHub {
     owner = "ricoberger";
     repo = "script_exporter";
     rev = "v${version}";
-    hash = "sha256-tVjwOuaRv3zk7r9UFKdKmcnfaq7YtRVt4pSZt2NAhvI=";
+    hash = "sha256-wMEYDDCDTv7jQfEtShf+11vpeX14LE9GmuBjLbr8Tec=";
   };
 
   postPatch = ''
