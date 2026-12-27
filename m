From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add ramdoys
Date: Sun, 27 Dec 2026 20:02:05 +0000
Message-ID: <608193.patch.b16aa6ecce71@nixpkgs.nixlore.dev>
In-Reply-To: <608193@nixpkgs.nixlore.dev>
References: <608193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608193/commits/b16aa6ecce71a88cf79fadf0c42a1da69076ae24
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a9bd6f5c00f6010fcd452a7ae27bb2df0efbe63b)
---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 08ce02a76590..6bc1ad83dea5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24883,6 +24883,11 @@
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
