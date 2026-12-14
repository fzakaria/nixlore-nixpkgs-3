From: "different-error" <tundra.louse2584@eagereverest.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/nordvpn: add Meshnet release note
Date: Mon, 14 Dec 2026 04:31:53 +0000
Message-ID: <602182.patch.97d3067d4e0f@nixpkgs.nixlore.dev>
In-Reply-To: <602182@nixpkgs.nixlore.dev>
References: <602182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602182/commits/97d3067d4e0f0189ad3d912f2ac7e300f40dc458
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meshnet support was merged before 26.11 was released, but did not
make it into that release, which was the first to include NordVPN.
Announce it in the 27.05 release notes instead.
---
 doc/release-notes/rl-2705.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index f3f279c07725..7df30a6a222d 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -72,6 +72,8 @@
 
 - `godot-mono` now supports using a dotnet version other than the one it was built with. To do so, override `useDotnetFromEnv` to `true` in the package and add your desired dotnet version (or versions using `dotnetCorePackages.combinePackages`) to your build time environment, e.g. in `stdenv.mkDerivation`'s `nativeBuildInputs`.
 
+- `nordvpn` now supports Meshnet.
+
 ## Nixpkgs Library {#sec-nixpkgs-release-27.05-lib}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
