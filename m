From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmtime_48: 48.0.11 -> 48.0.12
Date: Mon, 21 Dec 2026 21:08:19 +0000
Message-ID: <605714.patch.7380a1387116@nixpkgs.nixlore.dev>
In-Reply-To: <605714@nixpkgs.nixlore.dev>
References: <605714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605714/commits/7380a1387116e995c3265a520f00a56805467e39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmtime/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
index 53d225ae6f25..d76477b162c1 100644
--- a/pkgs/by-name/wa/wasmtime/package.nix
+++ b/pkgs/by-name/wa/wasmtime/package.nix
@@ -24,9 +24,9 @@ let
       cargoHash = "sha256-+sDjlI1XHWrXZw50B11Y4A2bJwFCgFMgnCh26i5Jpfg=";
     };
     lts-48 = {
-      version = "48.0.11";
-      hash = "sha256-/55CUeYaesyWvr1A7s0d55slPl7H4y3ewhLT8YrynoA=";
-      cargoHash = "sha256-DPQdlPLKQjgc508viGxRdFGrdxeERlzwQs42OVBkpjU=";
+      version = "48.0.12";
+      hash = "sha256-WnRYRvABFRoSn4IUw2uPe+60T4neGobGyo4mHiTzBEc=";
+      cargoHash = "sha256-A/meLB2swbz8l/krAqyvFlmrX2dUyuDGcY0zuJEWkjc=";
     };
     main = {
       version = "51.0.1";
