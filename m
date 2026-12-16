From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-ipmi-exporter: 1.10.1 -> 1.11.1
Date: Wed, 16 Dec 2026 13:40:23 +0000
Message-ID: <603205.patch.3643a4ab236f@nixpkgs.nixlore.dev>
In-Reply-To: <603205@nixpkgs.nixlore.dev>
References: <603205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603205/commits/3643a4ab236f1b2d7c4e4008abada94d19c77543
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-ipmi-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-ipmi-exporter/package.nix b/pkgs/by-name/pr/prometheus-ipmi-exporter/package.nix
index eeb8a2448e55..abffdd880dbc 100644
--- a/pkgs/by-name/pr/prometheus-ipmi-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-ipmi-exporter/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule rec {
   pname = "ipmi_exporter";
-  version = "1.10.1";
+  version = "1.11.1";
 
   src = fetchFromGitHub {
     owner = "prometheus-community";
     repo = "ipmi_exporter";
     rev = "v${version}";
-    hash = "sha256-U4vkOKxHKJyfsngn2JqZncq71BohBnGM7Z1hA79YhKA=";
+    hash = "sha256-FgPXUUh92oT2UAE3XaQSvo76AptjzPgZsBcazhJ1hJE=";
   };
 
-  vendorHash = "sha256-8ebarbsaHiufPEghgOlaRMouGdI1c1Yo8pjqG2bPdK8=";
+  vendorHash = "sha256-ymKXIgY9eyuT4sh88C7ItOg9x0LBQ3/soYsuux6kSPU=";
 
   nativeBuildInputs = [ makeWrapper ];
 
