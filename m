From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] fixup! fetchOneOf: easy multi-arch support
Date: Sat, 15 Oct 2016 16:05:40 +0000
Message-ID: <19582.patch.e064333fa438@nixpkgs.nixlore.dev>
In-Reply-To: <19582@nixpkgs.nixlore.dev>
References: <19582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19582/commits/e064333fa438b9eab092f3b68a4a09357c8cb6f1
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetch-one-of/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetch-one-of/default.nix b/pkgs/build-support/fetch-one-of/default.nix
index d9f25f9a6a16..8e083f649708 100644
--- a/pkgs/build-support/fetch-one-of/default.nix
+++ b/pkgs/build-support/fetch-one-of/default.nix
@@ -4,7 +4,7 @@
 #
 # Example usage:
 #
-#     fetchmulti stdenv.system {
+#     fetchOneOf stdenv.system {
 #        "x86_64-linux" = {
 #          url = "http://example.com/x86-linux.tar.gz";
 #          sha256 = "...";
