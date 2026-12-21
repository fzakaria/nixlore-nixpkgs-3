From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beam29Packages.erlang: 29.2 -> 29.2.1
Date: Mon, 21 Dec 2026 17:09:45 +0000
Message-ID: <605618.patch.a0cdc8ee2014@nixpkgs.nixlore.dev>
In-Reply-To: <605618@nixpkgs.nixlore.dev>
References: <605618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605618/commits/a0cdc8ee2014eba1954b0ce5f2fcfd6fd74c3b88
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/erlang/otp/compare/OTP-29.2...OTP-29.2.1

Changelog: https://github.com/erlang/otp/releases/tag/OTP-29.2.1
---
 pkgs/development/interpreters/erlang/29.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/29.nix b/pkgs/development/interpreters/erlang/29.nix
index 47c3175814cf..efbf2f3a4674 100644
--- a/pkgs/development/interpreters/erlang/29.nix
+++ b/pkgs/development/interpreters/erlang/29.nix
@@ -1,6 +1,6 @@
 genericBuilder:
 
 genericBuilder {
-  version = "29.2";
-  hash = "sha256-OPnaTEYUxTP4wDJDFckecc0+EzMx9HckCScwomOhNg4=";
+  version = "29.2.1";
+  hash = "sha256-sdeMARr51b9BCRbsC8LU4xI2tj8vLAX+PxgMhTtkDFI=";
 }
