From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add a date to name
Date: Tue, 26 Dec 2017 21:02:36 +0000
Message-ID: <33088.patch.4b481684b18c@nixpkgs.nixlore.dev>
In-Reply-To: <33088@nixpkgs.nixlore.dev>
References: <33088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33088/commits/4b481684b18c0859994e97595fd3805a0c640d4b
X-GitHub-Login: exFalso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/subdl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/subdl/default.nix b/pkgs/applications/video/subdl/default.nix
index 5f800ed8414d..32bd731f16e9 100644
--- a/pkgs/applications/video/subdl/default.nix
+++ b/pkgs/applications/video/subdl/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchFromGitHub, python3 }:
 
 stdenv.mkDerivation rec {
-  name = "subdl";
+  name = "subdl-0.0pre.2017.11.06";
 
   src = fetchFromGitHub {
     owner = "alexanderwink";
