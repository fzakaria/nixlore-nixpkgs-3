From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] beam28Packages.erlang: 28.5.0.10 -> 28.5.0.11
Date: Thu, 24 Dec 2026 09:41:59 +0000
Message-ID: <606832.patch.ea05a29887da@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/ea05a29887dad0efc1050906c772c44a547d5de7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094159.NA_koSmoVGiEzHEuUuno5aCuuVelwQ6E7aYbnh8JEuo@z>

Diff: https://github.com/erlang/otp/compare/OTP-28.5.0.10...OTP-28.5.0.11

Changelog: https://github.com/erlang/otp/releases/tag/OTP-28.5.0.11
(cherry picked from commit 9a8bc66324a872a52b37d008f365bdccf197a538)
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
