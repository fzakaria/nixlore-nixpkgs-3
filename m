From: "Michael Fellinger" <github@manveru.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix description
Date: Mon, 26 Aug 2019 20:54:10 +0000
Message-ID: <67533.patch.0cad45b8511b@nixpkgs.nixlore.dev>
In-Reply-To: <67533@nixpkgs.nixlore.dev>
References: <67533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67533/commits/0cad45b8511be826a94d06583e2c5f73a8f9b210
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/wayback_machine_downloader/default.nix          | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/wayback_machine_downloader/default.nix b/pkgs/applications/networking/wayback_machine_downloader/default.nix
index 6a166203e873..49471ebf7e39 100644
--- a/pkgs/applications/networking/wayback_machine_downloader/default.nix
+++ b/pkgs/applications/networking/wayback_machine_downloader/default.nix
@@ -7,8 +7,7 @@ bundlerApp {
   passthru.updateScript = bundlerUpdateScript "wayback_machine_downloader";
 
   meta = with lib; {
-    description =
-      "Download an entire website from the Internet Archive Wayback Machine.";
+    description = "Download websites from the Internet Archive Wayback Machine";
     homepage = "https://github.com/hartator/wayback-machine-downloader";
     license = licenses.mit;
     maintainers = [ maintainers.manveru ];
