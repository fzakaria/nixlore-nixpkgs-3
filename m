From: "Ben Buscarino" <buscari3@msu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fixed hash
Date: Sat, 18 Jan 2020 19:40:13 +0000
Message-ID: <77990.patch.986f572f765c@nixpkgs.nixlore.dev>
In-Reply-To: <77990@nixpkgs.nixlore.dev>
References: <77990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77990/commits/986f572f765cdff166aab6d8f36bbb5738df28c2
X-GitHub-Login: bailey-busc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/jetbrains-mono/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/jetbrains-mono/default.nix b/pkgs/data/fonts/jetbrains-mono/default.nix
index 3ee84e5a5fc0..c724fa96a8fa 100644
--- a/pkgs/data/fonts/jetbrains-mono/default.nix
+++ b/pkgs/data/fonts/jetbrains-mono/default.nix
@@ -4,7 +4,7 @@ let version = "1.0.0";
 in fetchzip {
   name = "jetbrains-mono";
   url = "https://download.jetbrains.com/fonts/JetBrainsMono-${version}.zip";
-  sha256 = "1znw1xihk4139bi1gacdpx5a3l3rpvhcmg3c2vwaj1g3kvhnyhnp";
+  sha256 = "0mwqi66d56v4ml1w7wjsiidrh153jvh0czafyic47rkvmxhnrrhv";
   stripRoot = false;
 
   postFetch = ''
