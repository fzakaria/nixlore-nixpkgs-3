From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Improve a checkInputs' comment's phrasing
Date: Fri, 04 Oct 2019 12:25:32 +0000
Message-ID: <70392.patch.4bbb6aa78d35@nixpkgs.nixlore.dev>
In-Reply-To: <70392@nixpkgs.nixlore.dev>
References: <70392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70392/commits/4bbb6aa78d35f6dec7eff218185a7566be70a53e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/tools/audio/beets/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
index f0f388f6e13d..25fd32c534ee 100644
--- a/pkgs/tools/audio/beets/default.nix
+++ b/pkgs/tools/audio/beets/default.nix
@@ -170,7 +170,7 @@ in pythonPackages.buildPythonApplication rec {
     rarfile
     responses
     # The following are plugin's deps but there are tests for them so we add them
-    # to our input no matter what the user may override in his overlays.
+    # to our input no matter what users may override in their overlays.
     pyxdg
     pylast
     discogs_client
