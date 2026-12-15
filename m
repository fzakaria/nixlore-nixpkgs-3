From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-ipmi-exporter: 1.10.1 -> 1.11.0
Date: Tue, 15 Dec 2026 08:39:37 +0000
Message-ID: <602689.patch.0d1f12f02850@nixpkgs.nixlore.dev>
In-Reply-To: <602689@nixpkgs.nixlore.dev>
References: <602689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602689/commits/0d1f12f02850afe1802f487e392876c416a1c081
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/prometheus-community/ipmi_exporter/compare/v1.10.1...v1.11.0

Changelog: https://github.com/prometheus-community/ipmi_exporter/blob/v1.11.0/CHANGELOG.md
---
 pkgs/by-name/pr/prometheus-ipmi-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-ipmi-exporter/package.nix b/pkgs/by-name/pr/prometheus-ipmi-exporter/package.nix
index eeb8a2448e55..1ec8b1ab6b61 100644
--- a/pkgs/by-name/pr/prometheus-ipmi-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-ipmi-exporter/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule rec {
   pname = "ipmi_exporter";
-  version = "1.10.1";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "prometheus-community";
     repo = "ipmi_exporter";
     rev = "v${version}";
-    hash = "sha256-U4vkOKxHKJyfsngn2JqZncq71BohBnGM7Z1hA79YhKA=";
+    hash = "sha256-mODLoyNk5qzc2FBqbCXeSet1iPaO6cnQM5hNOftczVU=";
   };
 
-  vendorHash = "sha256-8ebarbsaHiufPEghgOlaRMouGdI1c1Yo8pjqG2bPdK8=";
+  vendorHash = "sha256-ymKXIgY9eyuT4sh88C7ItOg9x0LBQ3/soYsuux6kSPU=";
 
   nativeBuildInputs = [ makeWrapper ];
 
