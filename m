From: "Klaas van Schelven" <klaas@vanschelven.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readline 7.0.3 -> 7.0.5
Date: Tue, 05 Jun 2018 19:16:22 +0000
Message-ID: <41493.patch.56313513addf@nixpkgs.nixlore.dev>
In-Reply-To: <41493@nixpkgs.nixlore.dev>
References: <41493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41493/commits/56313513addfd90c5bd832ca5862e54dcdf6dd12
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/readline/readline-7.0-patches.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/readline/readline-7.0-patches.nix b/pkgs/development/libraries/readline/readline-7.0-patches.nix
index 45bec6b64812..c34ef2bf97bb 100644
--- a/pkgs/development/libraries/readline/readline-7.0-patches.nix
+++ b/pkgs/development/libraries/readline/readline-7.0-patches.nix
@@ -4,4 +4,6 @@ patch: [
 (patch "001" "0xm3sxvwmss7ddyfb11n6pgcqd1aglnpy15g143vzcf75snb7hcs")
 (patch "002" "0n1dxmqsbjgrfxb1hgk5c6lsraw4ncbnzxlsx7m35nym6lncjiw7")
 (patch "003" "1027kmymniizcy0zbdlrczxfx3clxcdln5yq05q9yzlc6y9slhwy")
+(patch "004" "0r3bbaf12iz8m02z6p3fzww2m365fhn71xmzab2p62gj54s6h9gr")
+(patch "005" "0lxpa4f72y2nsgj6fgrhjk2nmmxvccys6aciwfxwchb5f21rq5fa")
 ]
