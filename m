From: "Brian McKenna" <brian@simpleenergy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove mimms name from description
Date: Fri, 12 Dec 2014 02:26:53 +0000
Message-ID: <5304.patch.8d7f4ae2e8bf@nixpkgs.nixlore.dev>
In-Reply-To: <5304@nixpkgs.nixlore.dev>
References: <5304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5304/commits/8d7f4ae2e8bf234313cc1c15b6a59019260754ed
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mimms/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/mimms/default.nix b/pkgs/applications/audio/mimms/default.nix
index 613b1058320e..b337dbf6d821 100644
--- a/pkgs/applications/audio/mimms/default.nix
+++ b/pkgs/applications/audio/mimms/default.nix
@@ -17,7 +17,7 @@ in
     meta = {
       homepage = https://savannah.nongnu.org/projects/mimms/;
       license = stdenv.lib.licenses.gpl3;
-      description = "mimms is an mms (e.g. mms://) stream downloader";
+      description = "An mms (e.g. mms://) stream downloader";
 
       longDescription = ''
         mimms is a program designed to allow you to download streams
