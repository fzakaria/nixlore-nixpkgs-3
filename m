From: "Daniel Drack" <daniel.drack@fullstacks.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add drackthor
Date: Tue, 15 Dec 2026 07:31:47 +0000
Message-ID: <602665.patch.e3cbb5a86148@nixpkgs.nixlore.dev>
In-Reply-To: <602665@nixpkgs.nixlore.dev>
References: <602665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602665/commits/e3cbb5a86148de04457a599c4cebc2913f68cc68
X-GitHub-Login: DrackThor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 86de3fc8b7d8..1c00c094d95c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7914,6 +7914,12 @@
     name = "Nico Jensch";
     keys = [ { fingerprint = "D245 D484 F357 8CB1 7FD6  DA6B 67DB 29BF F3C9 6757"; } ];
   };
+  drackthor = {
+    email = "daniel@drackthor.me";
+    github = "DrackThor";
+    githubId = 21087898;
+    name = "Daniel Drack";
+  };
   drafolin = {
     email = "derg@drafolin.ch";
     github = "drafolin";
