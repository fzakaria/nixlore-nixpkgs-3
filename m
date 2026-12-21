From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] beam28Packages.erlang: 28.5.0.10 -> 28.5.0.11
Date: Mon, 21 Dec 2026 17:09:44 +0000
Message-ID: <605618.patch.9a8bc66324a8@nixpkgs.nixlore.dev>
In-Reply-To: <605618@nixpkgs.nixlore.dev>
References: <605618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605618/commits/9a8bc66324a872a52b37d008f365bdccf197a538
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/erlang/otp/compare/OTP-28.5.0.10...OTP-28.5.0.11

Changelog: https://github.com/erlang/otp/releases/tag/OTP-28.5.0.11
---
 pkgs/development/interpreters/erlang/28.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/28.nix b/pkgs/development/interpreters/erlang/28.nix
index 9ed7b58cc78a..8ca3becac59c 100644
--- a/pkgs/development/interpreters/erlang/28.nix
+++ b/pkgs/development/interpreters/erlang/28.nix
@@ -1,6 +1,6 @@
 genericBuilder:
 
 genericBuilder {
-  version = "28.5.0.10";
-  hash = "sha256-tB5sO++NGkFfU3rJrPNThhmOcmtPjlVgbdVMk/ZKQWQ=";
+  version = "28.5.0.11";
+  hash = "sha256-EUxsTyZpYPQJURBxyRMQWXmmFRTJwFYKX7e7SSaQ+ho=";
 }
