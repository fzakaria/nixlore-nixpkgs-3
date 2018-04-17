From: "Patrick Hilhorst" <patrickhilhorst97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.scapy: remove name attribute
Date: Tue, 17 Apr 2018 10:23:34 +0000
Message-ID: <39058.patch.cbc84a1e7aef@nixpkgs.nixlore.dev>
In-Reply-To: <39058@nixpkgs.nixlore.dev>
References: <39058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39058/commits/cbc84a1e7aef1b58acfd259eaa8898c6d1018e5d
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scapy/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/scapy/default.nix b/pkgs/development/python-modules/scapy/default.nix
index d7b2a827f7d1..c24592ef9650 100644
--- a/pkgs/development/python-modules/scapy/default.nix
+++ b/pkgs/development/python-modules/scapy/default.nix
@@ -6,7 +6,6 @@
 buildPythonPackage rec {
   pname = "scapy";
   version = "2.4.0";
-  name = pname + "-" + version;
 
   disabled = isPyPy;
 
