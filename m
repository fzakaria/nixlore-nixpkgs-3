From: "Daniel Kuehn" <daniel@kuehn.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] sheepdog: Fix hash to the correct, base64 that nix expects
Date: Mon, 02 Oct 2017 16:34:18 +0000
Message-ID: <30025.patch.383ad1b33a07@nixpkgs.nixlore.dev>
In-Reply-To: <30025@nixpkgs.nixlore.dev>
References: <30025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30025/commits/383ad1b33a07cb3c6e71577624471534416daf07
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/sheepdog/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/sheepdog/default.nix b/pkgs/tools/filesystems/sheepdog/default.nix
index ea748bf239bb..a96421062144 100644
--- a/pkgs/tools/filesystems/sheepdog/default.nix
+++ b/pkgs/tools/filesystems/sheepdog/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     owner  = "sheepdog";
     repo   = "sheepdog";
     rev    = "${version}";
-    sha256 = "0c4f454d6185617f67e6ebe60c6735f481ea46460c84e2132a1c47090cf8b857";
+    sha256 = "0f4l44w2a8zl92agwsmrxssdw3z4lvcxi0hac4kcj8yr4rqwlm0z";
   };
 
   buildInputs = [ 
