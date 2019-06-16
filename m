From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3-wk-switch: 2019-06-14 -> 2019-05-10
Date: Sun, 16 Jun 2019 19:09:18 +0000
Message-ID: <63233.patch.4770602dbdd3@nixpkgs.nixlore.dev>
In-Reply-To: <63233@nixpkgs.nixlore.dev>
References: <63233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63233/commits/4770602dbdd3729c68da03a8a97a9de596861bbf
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/wk-switch.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/i3/wk-switch.nix b/pkgs/applications/window-managers/i3/wk-switch.nix
index 5b1cdbe05f5d..8f8d29cc4199 100644
--- a/pkgs/applications/window-managers/i3/wk-switch.nix
+++ b/pkgs/applications/window-managers/i3/wk-switch.nix
@@ -2,13 +2,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "i3-wk-switch";
-  version = "2019-05-10";
+  version = "2019-06-14";
 
   src = fetchFromGitHub {
     owner = "tmfink";
     repo = pname;
-    rev = "05a2d5d35e9841d2a26630f1866fc0a0e8e708eb";
-    sha256 = "0ln192abdqrrs7rdazp9acbji2y6pf68z2d1by4nf2q529dh24dc";
+    rev = "522b63f6d265e0b7108a7f26fb0ce76810a2f480";
+    sha256 = "0m9zdj7w9z93lcrdgpflrqn1cnp91ann3jf1l4ipjl1nzz2kin13";
   };
 
   propagatedBuildInputs = with python3Packages; [ i3ipc ];
