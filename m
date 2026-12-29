From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/overlays: drop section wording
Date: Tue, 29 Dec 2026 13:36:02 +0000
Message-ID: <608930.patch.bee10493673a@nixpkgs.nixlore.dev>
In-Reply-To: <608930@nixpkgs.nixlore.dev>
References: <608930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608930/commits/bee10493673a716fb022ecb5fef804cf74b1d834
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/using/overlays.chapter.md  | 2 +-
 doc/using/overrides.chapter.md | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/using/overlays.chapter.md b/doc/using/overlays.chapter.md
index c9b631500e78..a4f67ac5032e 100644
--- a/doc/using/overlays.chapter.md
+++ b/doc/using/overlays.chapter.md
@@ -24,7 +24,7 @@ The list of overlays is determined as follows.
 
 2.  Otherwise, if the Nix path entry `<nixpkgs-overlays>` exists, we look for overlays at that path, as described below.
 
-    See the [section on `NIX_PATH`](https://nixos.org/manual/nix/stable/command-ref/env-common.html#env-NIX_PATH) in the Nix manual for more details on how to set a value for `<nixpkgs-overlays>.`
+    See [`NIX_PATH`](https://nixos.org/manual/nix/stable/command-ref/env-common.html#env-NIX_PATH) for more details on how to set a value for `<nixpkgs-overlays>.`
 
 3.  If one of `~/.config/nixpkgs/overlays.nix` and `~/.config/nixpkgs/overlays/` exists, then we look for overlays at that path, as described below. It is an error if both exist.
 
diff --git a/doc/using/overrides.chapter.md b/doc/using/overrides.chapter.md
index 1b139c90f1fa..72276b4fa771 100644
--- a/doc/using/overrides.chapter.md
+++ b/doc/using/overrides.chapter.md
@@ -27,7 +27,7 @@ pkgs.foo.override (previous: {
 })
 ```
 
-<!-- TODO: move below programlisting to a new section about extending and overlays and reference it -->
+<!-- TODO: move below programlisting to a new location about extending and overlays and reference it -->
 
 ```nix
 import pkgs.path {
