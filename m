From: "Ruben Maher" <r@rkm.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] awsebcli: tiny whitespace fix
Date: Thu, 02 Nov 2017 23:10:29 +0000
Message-ID: <31162.patch.fcf0df2cf6e5@nixpkgs.nixlore.dev>
In-Reply-To: <31162@nixpkgs.nixlore.dev>
References: <31162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31162/commits/fcf0df2cf6e5e71cc1a13b230e121c946ca4c945
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/awsebcli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/virtualization/awsebcli/default.nix b/pkgs/tools/virtualization/awsebcli/default.nix
index cb1285504d25..8b1174622b11 100644
--- a/pkgs/tools/virtualization/awsebcli/default.nix
+++ b/pkgs/tools/virtualization/awsebcli/default.nix
@@ -1,4 +1,4 @@
- { stdenv, python }:
+{ stdenv, python }:
 let
 
   localPython = python.override {
