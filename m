From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rocq-core: 9.3.0 -> 9.3.1
Date: Tue, 15 Dec 2026 10:24:41 +0000
Message-ID: <602717.patch.77bb04a186c5@nixpkgs.nixlore.dev>
In-Reply-To: <602717@nixpkgs.nixlore.dev>
References: <602717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602717/commits/77bb04a186c5433ea14473fef8a088f873691ba7
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215102441.7UzzqPCydWOw-mP_VT8i94AP1PGgEjHTBQ5J7-t6Y4E@z>

---
 pkgs/applications/science/logic/coq/default.nix       | 1 +
 pkgs/applications/science/logic/rocq-core/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
index 308311619d95..de1ebbbe92ce 100644
--- a/pkgs/applications/science/logic/coq/default.nix
+++ b/pkgs/applications/science/logic/coq/default.nix
@@ -78,6 +78,7 @@ let
     "9.2.0".sha256 = "sha256-rVhv2GLImdVPgRwwTQ+wiWNtRUflMrES0ElIrdTIN1s=";
     "9.2.1".hash = "sha256-8+4c+ZeMiVbpv66A2Dd6CCMsORw0wpADFwHdk/sccFM=";
     "9.3.0".sha256 = "sha256-Wr9+5Mq3/hS3gnyZDnzBo9aJCjeqQDGi4eaU1LinwaE=";
+    "9.3.1".hash = "sha256-DAzL+STWQdL+rMZILta57CML77gS3Jzj/0eYI1qLJeQ=";
   };
   releaseRev = v: "V${v}";
   fetched =
diff --git a/pkgs/applications/science/logic/rocq-core/default.nix b/pkgs/applications/science/logic/rocq-core/default.nix
index a58ad8f6a48d..d09d8eb0d038 100644
--- a/pkgs/applications/science/logic/rocq-core/default.nix
+++ b/pkgs/applications/science/logic/rocq-core/default.nix
@@ -31,6 +31,7 @@ let
     "9.2.0".sha256 = "sha256-rVhv2GLImdVPgRwwTQ+wiWNtRUflMrES0ElIrdTIN1s=";
     "9.2.1".hash = "sha256-8+4c+ZeMiVbpv66A2Dd6CCMsORw0wpADFwHdk/sccFM=";
     "9.3.0".sha256 = "sha256-Wr9+5Mq3/hS3gnyZDnzBo9aJCjeqQDGi4eaU1LinwaE=";
+    "9.3.1".hash = "sha256-DAzL+STWQdL+rMZILta57CML77gS3Jzj/0eYI1qLJeQ=";
   };
   releaseRev = v: "V${v}";
   fetched =
