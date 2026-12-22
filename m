From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nak: 0.22.3 -> 0.23.0
Date: Tue, 22 Dec 2026 08:25:20 +0000
Message-ID: <605911.patch.7616ffdbf73c@nixpkgs.nixlore.dev>
In-Reply-To: <605911@nixpkgs.nixlore.dev>
References: <605911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605911/commits/7616ffdbf73ce0e5253cdcbca7b7597cdae9862f
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fiatjaf/nak/compare/v0.22.3...v0.23.0

Changelog: https://github.com/fiatjaf/nak/releases/tag/v0.23.0
---
 pkgs/by-name/na/nak/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/na/nak/package.nix b/pkgs/by-name/na/nak/package.nix
index 0ef3f28e36c6..b0c0eaee8cd3 100644
--- a/pkgs/by-name/na/nak/package.nix
+++ b/pkgs/by-name/na/nak/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "nak";
-  version = "0.22.3";
+  version = "0.23.0";
 
   src = fetchFromGitHub {
     owner = "fiatjaf";
     repo = "nak";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gsEgPpMjooqlqGEKaxqH+bLOfs1yFxwJV5TRWf5ix0c=";
+    hash = "sha256-rzc9x+YraS+MeDZZlV+v0D+y758/1f3NOJ5fPO4Z1vM=";
   };
 
-  vendorHash = "sha256-s2/OtbzLOnCZnBMRqCWdKy1NdXjZ8LLlqoxetd+PYio=";
+  vendorHash = "sha256-yO4Qb3ExFmAlioDhU8q2vPJ4NDKgKyhO4axXo+wxLM0=";
 
   ldflags = [
     "-s"
