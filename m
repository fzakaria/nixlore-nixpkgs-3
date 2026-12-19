From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coder: 2.39.5 -> 2.39.7
Date: Sat, 19 Dec 2026 13:56:46 +0000
Message-ID: <604664.patch.897203dd3094@nixpkgs.nixlore.dev>
In-Reply-To: <604664@nixpkgs.nixlore.dev>
References: <604664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604664/commits/897203dd30947dd05920a6798ab73d9826553c70
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coder/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/co/coder/package.nix b/pkgs/by-name/co/coder/package.nix
index 8858c8cbe393..a0ca7d6b4146 100644
--- a/pkgs/by-name/co/coder/package.nix
+++ b/pkgs/by-name/co/coder/package.nix
@@ -15,19 +15,19 @@ let
 
   channels = {
     stable = {
-      version = "2.39.5";
+      version = "2.39.7";
       hash = {
-        x86_64-linux = "sha256-vied4H/SJbisl7ayNq+1GhCMnTISLNS5dXaZMPZUZVY=";
-        aarch64-linux = "sha256-oam9fyUN21SLtmO5JQ+T4W0mM1NhyPLvQ0aJaavjK5Y=";
-        aarch64-darwin = "sha256-mxT/f0UqsEneDjTTgmwwHbgVYRz0oc8Ho/hWVO1OIqI=";
+        x86_64-linux = "sha256-8f5XtC00IbrVT8S+lfpux57Y8Ze2u20fzpN4ua30V7A=";
+        aarch64-linux = "sha256-nsaKjAlrgV9ymuWz9Mzhn2nz44NMtA7fLEViJVjldhY=";
+        aarch64-darwin = "sha256-4jy8gGpPMj7MxVBT7uWr9QIJe045qEx1H15jO1qtY6s=";
       };
     };
     mainline = {
-      version = "2.40.0";
+      version = "2.40.2";
       hash = {
-        x86_64-linux = "sha256-nAbbSiImDss86mqs5JDsG/sakk1zwqC76OsIXWl68wo=";
-        aarch64-linux = "sha256-xAr6SD8oU82vz3OlodHUDwykNDpf/fI90UWu0KX1XOo=";
-        aarch64-darwin = "sha256-ehUGlejJuJ76SNvp9IMHYLkEfl1+NrYAowQnTS8yuQs=";
+        x86_64-linux = "sha256-Rcztnz7pMRHryIs9OM8KDYWw47uDpmwb6p+or1XO2ms=";
+        aarch64-linux = "sha256-fRx8Todd4kHpLgsLQw4hILwEDh1J5ax9kETVaJdoDfQ=";
+        aarch64-darwin = "sha256-+mgFVIV9/QtM39kb8cBiJMQi1xiFcNamDRLFP4kUS2g=";
       };
     };
   };
