From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release-small: drop latestKernel.login
Date: Sun, 19 Apr 2020 19:22:28 +0000
Message-ID: <85577.patch.4f7e4a6b5910@nixpkgs.nixlore.dev>
In-Reply-To: <85577@nixpkgs.nixlore.dev>
References: <85577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85577/commits/4f7e4a6b59104e2621a3292d188b24215b2a21d7
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This partially reverts e133e396df9f5a466f2de592dd0b429dee62c959.
---
 nixos/release-small.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index ed7bbd81138f..6da2c59cedd4 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -101,7 +101,6 @@ in rec {
         "nixos.tests.installer.separateBoot.x86_64-linux"
         "nixos.tests.installer.simple.x86_64-linux"
         "nixos.tests.ipv6.x86_64-linux"
-        "nixos.tests.latestKernel.login.x86_64-linux"
         "nixos.tests.login.x86_64-linux"
         "nixos.tests.misc.x86_64-linux"
         "nixos.tests.nat.firewall-conntrack.x86_64-linux"
