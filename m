From: "Markus Kohlhase" <mail@markus-kohlhase.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prosody: updated to v0.9.6
Date: Wed, 29 Oct 2014 20:12:21 +0000
Message-ID: <4724.patch.bc86dfa6b557@nixpkgs.nixlore.dev>
In-Reply-To: <4724@nixpkgs.nixlore.dev>
References: <4724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4724/commits/bc86dfa6b5571fed62b851cea963a5caf9931239
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/xmpp/prosody/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
index d8d44ec8a4c8..1d85984a7b95 100644
--- a/pkgs/servers/xmpp/prosody/default.nix
+++ b/pkgs/servers/xmpp/prosody/default.nix
@@ -10,11 +10,11 @@ let
 in
 
 stdenv.mkDerivation rec {
-  version = "0.9.5";
+  version = "0.9.6";
   name = "prosody-${version}";
   src = fetchurl {
     url = "http://prosody.im/downloads/source/${name}.tar.gz";
-    sha256 = "1gcvmdsyx3fjiqybgkp8vr847p9rlfz42lywxpph3jc14yh63z3n";
+    sha256 = "1rs0aqn1rkddgfq9pm7mi7xm5lbvxjpf8d8ijc085fc90zwqq8bm";
   };
 
   communityModules = fetchhg {
