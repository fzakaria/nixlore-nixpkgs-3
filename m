From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-runner: 19.6.2 -> 19.7.0
Date: Thu, 17 Dec 2026 16:12:33 +0000
Message-ID: <603825.patch.18a631ec5916@nixpkgs.nixlore.dev>
In-Reply-To: <603825@nixpkgs.nixlore.dev>
References: <603825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603825/commits/18a631ec5916e357c45002cb76fb7adab49d759c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlab-runner/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-runner/package.nix b/pkgs/by-name/gi/gitlab-runner/package.nix
index 16521c739b46..070bb8af227a 100644
--- a/pkgs/by-name/gi/gitlab-runner/package.nix
+++ b/pkgs/by-name/gi/gitlab-runner/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitlab-runner";
-  version = "19.6.2";
+  version = "19.7.0";
 
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-runner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LocwIb9BBiSIxFDFfKaw81ckrJGD3pdUUgr2s4+TThQ=";
+    hash = "sha256-baMRlCOEwD1kBC+5pjLD7KECHkiHk0fygX3NsNr5NIw=";
   };
 
-  vendorHash = "sha256-tUs0vvUX39pA/meBuhI9GGN000OX6nG0kohh7jtNoTk=";
+  vendorHash = "sha256-1hECmw0ffvtNU2lW8Al1dWlNzbjotbeDmJBoYas8/M8=";
 
   # For patchShebangs
   buildInputs = [ bash ];
