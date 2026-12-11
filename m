From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add ramdoys
Date: Fri, 11 Dec 2026 11:40:47 +0000
Message-ID: <600743.patch.3a1ebb6f731e@nixpkgs.nixlore.dev>
In-Reply-To: <600743@nixpkgs.nixlore.dev>
References: <600743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600743/commits/3a1ebb6f731e540e309db9caf3a0e59fb5c1cfc7
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ramdoys volunteered to maintain Discord Phoenix

https://redirect.github.com/NixOS/nixpkgs/pull/600743#issuecomment-7777716383
---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e12c0eea6b3c..d736b3bd98b9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25087,6 +25087,11 @@
     githubId = 14830;
     keys = [ { fingerprint = "978C 4D08 058B A26E B97C  B518 2078 2DBC ACFA ACDA"; } ];
   };
+  ramdoys = {
+    name = "ramdoys";
+    github = "ramdoys";
+    githubId = 110587216;
+  };
   ramkromberg = {
     email = "ramkromberg@mail.com";
     github = "RamKromberg";
