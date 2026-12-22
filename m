From: "Daniel Drack" <daniel.drack@fullstacks.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add drackthor
Date: Tue, 22 Dec 2026 07:35:27 +0000
Message-ID: <605895.patch.da2fb275c5ea@nixpkgs.nixlore.dev>
In-Reply-To: <605895@nixpkgs.nixlore.dev>
References: <605895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605895/commits/da2fb275c5ea79891cf85b836296b6f28c4f810d
X-GitHub-Login: DrackThor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6f3ac3bb8bf2..0021d786467b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7956,6 +7956,12 @@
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
