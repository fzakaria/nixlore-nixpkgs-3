From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] beam29Packages.erlang: 29.2 -> 29.2.1
Date: Thu, 24 Dec 2026 09:42:00 +0000
Message-ID: <606832.patch.509255057d85@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/509255057d851529a0cbedee56b99865d6e325a0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094200.laTdcmNGtyKlJK_2uApWq6ZvkMNcDrqkibY5UjEQCZk@z>

Diff: https://github.com/erlang/otp/compare/OTP-29.2...OTP-29.2.1

Changelog: https://github.com/erlang/otp/releases/tag/OTP-29.2.1
(cherry picked from commit a0cdc8ee2014eba1954b0ce5f2fcfd6fd74c3b88)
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
