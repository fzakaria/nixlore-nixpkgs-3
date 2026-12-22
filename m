From: "ReStranger" <restranger@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/throne: allow resolve1.set-dns-over-tls action
Date: Tue, 22 Dec 2026 16:48:32 +0000
Message-ID: <606028.patch.0495e2e019f8@nixpkgs.nixlore.dev>
In-Reply-To: <606028@nixpkgs.nixlore.dev>
References: <606028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606028/commits/0495e2e019f878adbf56e830332d4cdfecefc579
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: ReStranger <restranger@disroot.org>
---
 nixos/modules/programs/throne.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/throne.nix b/nixos/modules/programs/throne.nix
index 633d09f13cdc..b4d0682cfcd4 100644
--- a/nixos/modules/programs/throne.nix
+++ b/nixos/modules/programs/throne.nix
@@ -75,6 +75,7 @@ in
                 "org.freedesktop.resolve1.flush-caches",
                 "org.freedesktop.resolve1.revert",
                 "org.freedesktop.resolve1.set-default-route",
+                "org.freedesktop.resolve1.set-dns-over-tls",
                 "org.freedesktop.resolve1.set-dns-servers",
                 "org.freedesktop.resolve1.set-domains"
               ];
