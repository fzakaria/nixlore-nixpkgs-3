From: "Matthew Glazar" <strager.nds@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chatterino2: update GitHub account name
Date: Sun, 02 Feb 2020 04:18:37 +0000
Message-ID: <79073.patch.0969cb845fbf@nixpkgs.nixlore.dev>
In-Reply-To: <79073@nixpkgs.nixlore.dev>
References: <79073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79073/commits/0969cb845fbf1839e30ac96632781c14911fc979
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On GitHub, chatterino2 moved from https://github.com/fourtf/chatterino2
to https://github.com/Chatterino/chatterino2. The old URL redirects to
the new URL, but update Nixpkgs' source URL and homepage to point to the
new URL to reduce confusion.
---
 .../networking/instant-messengers/chatterino2/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/chatterino2/default.nix b/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
index b46a54cabbc3..01d8c78dd9d3 100644
--- a/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
+++ b/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
@@ -4,7 +4,7 @@ mkDerivation rec {
   pname = "chatterino2";
   version = "2.1.7";
   src = fetchFromGitHub {
-    owner = "fourtf";
+    owner = "Chatterino";
     repo = pname;
     rev = "v${version}";
     sha256 = "0bbdzainfa7hlz5p0jfq4y04i3wix7z3i6w193906bi4gr9wilpg";
@@ -28,7 +28,7 @@ mkDerivation rec {
       the second installment of the Twitch chat client series
       "Chatterino".
     '';
-    homepage = "https://github.com/fourtf/chatterino2";
+    homepage = "https://github.com/Chatterino/chatterino2";
     license = licenses.mit;
     platforms = platforms.unix;
     maintainers = with maintainers; [ rexim ];
