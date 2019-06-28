From: "Erik Nygren" <dev@erik.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trivial-builders: Fix writeShellScript example
Date: Fri, 28 Jun 2019 08:17:10 +0000
Message-ID: <63888.patch.82f3530ee431@nixpkgs.nixlore.dev>
In-Reply-To: <63888@nixpkgs.nixlore.dev>
References: <63888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63888/commits/82f3530ee4313f9230f44ec5ff01f8f25bc1631a
X-GitHub-Login: Kirens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index b66c1d9e4d15..5706a98f6008 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -143,7 +143,7 @@ rec {
    * Automatically includes interpreter above the contents passed.
    *
    * Example:
-   * # Writes my-file to /nix/store/<store path>/my-file and makes executable.
+   * # Writes my-file to /nix/store/<store path> and makes executable.
    * writeShellScript "my-file"
    *   ''
    *   Contents of File
