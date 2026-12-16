From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitwatch: 0.6 -> 0.7
Date: Wed, 16 Dec 2026 04:59:55 +0000
Message-ID: <603058.patch.0e7fb4e6299c@nixpkgs.nixlore.dev>
In-Reply-To: <603058@nixpkgs.nixlore.dev>
References: <603058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603058/commits/0e7fb4e6299c8c7d3dcd9d5cb81e7ae5ddd68d11
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitwatch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitwatch/package.nix b/pkgs/by-name/gi/gitwatch/package.nix
index 75b1e35bd4a3..9aaf277adcdf 100644
--- a/pkgs/by-name/gi/gitwatch/package.nix
+++ b/pkgs/by-name/gi/gitwatch/package.nix
@@ -14,12 +14,12 @@
 runCommand "gitwatch"
   rec {
     pname = "gitwatch";
-    version = "0.6";
+    version = "0.7";
     src = fetchFromGitHub {
       owner = "gitwatch";
       repo = "gitwatch";
       rev = "v${version}";
-      hash = "sha256-O8Qk2fGBAT7NGJYd+PIGOaiDQAnexsDm1y+KFHabQEM=";
+      hash = "sha256-Cx4kbXaRMMnYQHbto6o3UqMI6p+CIuix9eiD47N+/R0=";
     };
     nativeBuildInputs = [ makeWrapper ];
 
