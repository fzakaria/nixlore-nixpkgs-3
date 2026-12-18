From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ani-cli: 5.1 -> 5.2
Date: Fri, 18 Dec 2026 14:51:25 +0000
Message-ID: <604240.patch.fe97f4a9d3dc@nixpkgs.nixlore.dev>
In-Reply-To: <604240@nixpkgs.nixlore.dev>
References: <604240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604240/commits/fe97f4a9d3dc87d19f9e5bb8f6d646418c648849
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ani-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/ani-cli/package.nix b/pkgs/by-name/an/ani-cli/package.nix
index d43d53aae8b8..9877d509c0a5 100644
--- a/pkgs/by-name/an/ani-cli/package.nix
+++ b/pkgs/by-name/an/ani-cli/package.nix
@@ -27,13 +27,13 @@ in
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "ani-cli";
-  version = "5.1";
+  version = "5.2";
 
   src = fetchFromGitHub {
     owner = "pystardust";
     repo = "ani-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lPQA3iO3F/9NS2IziQccsJ3aai6WMQy6YObdB3mDCZA=";
+    hash = "sha256-itJRdhZpB1iaisDnU6kCAwLvKiwGZH05+ik292HS4LU=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
