From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add ramdoys
Date: Fri, 11 Dec 2026 11:40:47 +0000
Message-ID: <600743.patch.a9bd6f5c00f6@nixpkgs.nixlore.dev>
In-Reply-To: <600743@nixpkgs.nixlore.dev>
References: <600743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600743/commits/a9bd6f5c00f6010fcd452a7ae27bb2df0efbe63b
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ef0085121a0e..6b06df6b361e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25134,6 +25134,11 @@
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
