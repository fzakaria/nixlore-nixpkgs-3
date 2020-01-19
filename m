From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update pkgs/tools/misc/h/default.nix
Date: Sun, 19 Jan 2020 08:56:48 +0000
Message-ID: <78017.patch.1a977203693c@nixpkgs.nixlore.dev>
In-Reply-To: <78017@nixpkgs.nixlore.dev>
References: <78017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78017/commits/1a977203693c42d85f515bf668c3125b06b64b80
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jon <jonringer@users.noreply.github.com>
---
 pkgs/tools/misc/h/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/h/default.nix b/pkgs/tools/misc/h/default.nix
index 4688136f472e..13e845de60b3 100644
--- a/pkgs/tools/misc/h/default.nix
+++ b/pkgs/tools/misc/h/default.nix
@@ -1,4 +1,5 @@
 { stdenv, fetchFromGitHub, makeWrapper, ruby }:
+
 stdenv.mkDerivation rec {
   pname = "h";
   version = "1.0.0";
