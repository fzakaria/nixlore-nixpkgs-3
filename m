From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildkite-agent-metrics: add mainProgram
Date: Fri, 01 Jan 2027 14:45:50 +0000
Message-ID: <610177.patch.3920958ddb89@nixpkgs.nixlore.dev>
In-Reply-To: <610177@nixpkgs.nixlore.dev>
References: <610177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610177/commits/3920958ddb89f39e466eb79c16bacd10d6ab8da4
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buildkite-agent-metrics/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bu/buildkite-agent-metrics/package.nix b/pkgs/by-name/bu/buildkite-agent-metrics/package.nix
index cf7f07a2e3d4..dbeec6d9273a 100644
--- a/pkgs/by-name/bu/buildkite-agent-metrics/package.nix
+++ b/pkgs/by-name/bu/buildkite-agent-metrics/package.nix
@@ -34,6 +34,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Command-line tool (and Lambda) for collecting Buildkite agent metrics";
     homepage = "https://github.com/buildkite/buildkite-agent-metrics";
+    mainProgram = "buildkite-agent-metrics";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ cbrxyz ];
   };
