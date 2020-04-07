From: "Jesse Wattenbarger" <jesse.j.wattenbarger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/interpreters/hy/default.nix
Date: Tue, 07 Apr 2020 20:00:26 +0000
Message-ID: <84661.patch.85738f6dab02@nixpkgs.nixlore.dev>
In-Reply-To: <84661@nixpkgs.nixlore.dev>
References: <84661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84661/commits/85738f6dab0220ebb46fdeab90715d227adffaf4
X-GitHub-Login: jjwatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jon <jonringer@users.noreply.github.com>
---
 pkgs/development/interpreters/hy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/hy/default.nix b/pkgs/development/interpreters/hy/default.nix
index cba8bf720c53..a3aca532b0f3 100644
--- a/pkgs/development/interpreters/hy/default.nix
+++ b/pkgs/development/interpreters/hy/default.nix
@@ -3,6 +3,7 @@
 python3Packages.buildPythonApplication rec {
   pname = "hy";
   version = "0.18.0";
+
   src = python3Packages.fetchPypi {
     inherit pname version;
     sha256 = "04dfwm336gw61fmgwikvh0cnxk682p19b4w555wl5d7mlym4rwj2";
