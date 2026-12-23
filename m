From: "Paul Joubert" <paul@trespaul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] doc: fix multiple spaces after `#` in heading
Date: Wed, 23 Dec 2026 14:31:59 +0000
Message-ID: <606438.patch.6e63b30d4d48@nixpkgs.nixlore.dev>
In-Reply-To: <606438@nixpkgs.nixlore.dev>
References: <606438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606438/commits/6e63b30d4d480a63bc373a67155bff858ccf8eb6
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/mpi-check-hook.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/hooks/mpi-check-hook.section.md b/doc/hooks/mpi-check-hook.section.md
index 284f6dbda52e..168bf4edc74f 100644
--- a/doc/hooks/mpi-check-hook.section.md
+++ b/doc/hooks/mpi-check-hook.section.md
@@ -1,4 +1,4 @@
-#  mpiCheckPhaseHook {#setup-hook-mpi-check}
+# mpiCheckPhaseHook {#setup-hook-mpi-check}
 
 This hook can be used to setup a check phase that requires running a MPI application.
 It detects the present MPI implementation type and exports the necessary environment variables to use `mpirun` and `mpiexec` in a Nix sandbox.
