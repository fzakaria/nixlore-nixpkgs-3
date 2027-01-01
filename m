From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pvz-portable-unwrapped: 0.3.2 -> 0.3.3
Date: Fri, 01 Jan 2027 23:52:08 +0000
Message-ID: <610363.patch.a37e38f2b178@nixpkgs.nixlore.dev>
In-Reply-To: <610363@nixpkgs.nixlore.dev>
References: <610363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610363/commits/a37e38f2b1788e244f2f7e8aca8ce6dba37e4171
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pv/pvz-portable-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pv/pvz-portable-unwrapped/package.nix b/pkgs/by-name/pv/pvz-portable-unwrapped/package.nix
index 85f720341523..d29eda59a13c 100644
--- a/pkgs/by-name/pv/pvz-portable-unwrapped/package.nix
+++ b/pkgs/by-name/pv/pvz-portable-unwrapped/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pvz-portable-unwrapped";
-  version = "0.3.2";
+  version = "0.3.3";
 
   src = fetchFromGitHub {
     owner = "wszqkzqk";
     repo = "PvZ-Portable";
     tag = finalAttrs.version;
-    hash = "sha256-6GfZvxS1cSn61reISTQUDW7Tj5jqMOpHQbBQKmpSAWc=";
+    hash = "sha256-7HEEPFOPov8pKinDVoGNeKWjV1gwodhAw7JOmi6UB/k=";
   };
 
   nativeBuildInputs = [
