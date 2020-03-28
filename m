From: "eyjhbb@gmail.com" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] flexget: readd transmissionrpc
Date: Sat, 28 Mar 2020 01:13:14 +0000
Message-ID: <83556.patch.71a0ae43f09c@nixpkgs.nixlore.dev>
In-Reply-To: <83556@nixpkgs.nixlore.dev>
References: <83556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83556/commits/71a0ae43f09cfaded69dd3f60dec6f0b1ac3a9af
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f88cd71e96147be7401d99a67f65247225402675)
---
 pkgs/applications/networking/flexget/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/flexget/default.nix b/pkgs/applications/networking/flexget/default.nix
index a509d9be3294..460ac0cf293c 100644
--- a/pkgs/applications/networking/flexget/default.nix
+++ b/pkgs/applications/networking/flexget/default.nix
@@ -52,6 +52,8 @@ python3Packages.buildPythonApplication rec {
     sqlalchemy
     terminaltables
     zxcvbn
+    # plugins
+    transmissionrpc
   ];
 
   meta = with lib; {
