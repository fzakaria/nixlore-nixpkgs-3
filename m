From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove incorrect sentence from make-channel comment
Date: Tue, 02 Oct 2018 20:14:02 +0000
Message-ID: <47679.patch.17e863d0176f@nixpkgs.nixlore.dev>
In-Reply-To: <47679@nixpkgs.nixlore.dev>
References: <47679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47679/commits/17e863d0176f76712b4d12e58364e80bedbf7285
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides being incorrect, claims like these tend to stick around
after they become incorrect.
---
 nixos/lib/make-channel.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/make-channel.nix b/nixos/lib/make-channel.nix
index 0db4a46151de..9b920b989fcf 100644
--- a/nixos/lib/make-channel.nix
+++ b/nixos/lib/make-channel.nix
@@ -1,6 +1,6 @@
 /* Build a channel tarball. These contain, in addition to the nixpkgs
  * expressions themselves, files that indicate the version of nixpkgs
- * that they represent. This only seems to be used by Travis.
+ * that they represent.
  */
 { pkgs, nixpkgs, version, versionSuffix }:
 
