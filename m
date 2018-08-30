From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Nix minimal version: 1.11 -> 2.0
Date: Thu, 30 Aug 2018 12:11:17 +0000
Message-ID: <45779.patch.7d1968c0e38f@nixpkgs.nixlore.dev>
In-Reply-To: <45779@nixpkgs.nixlore.dev>
References: <45779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45779/commits/7d1968c0e38f6fcbf503939f732619e122936eee
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Placeholders are just too convenient.
---
 lib/minver.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/minver.nix b/lib/minver.nix
index 2147820c0e49..fee6b65a2447 100644
--- a/lib/minver.nix
+++ b/lib/minver.nix
@@ -1,2 +1,2 @@
 # Expose the minimum required version for evaluating Nixpkgs
-"1.11"
+"2.0"
