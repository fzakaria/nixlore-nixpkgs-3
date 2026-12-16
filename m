From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc/release-notes: nix-serve deprecated & broken with Nix>= 2.35
Date: Wed, 16 Dec 2026 08:25:04 +0000
Message-ID: <603101.patch.3e081464ab7f@nixpkgs.nixlore.dev>
In-Reply-To: <603101@nixpkgs.nixlore.dev>
References: <603101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603101/commits/3e081464ab7f8e745937a4ff4cabac189d8fc861
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

more context:
- https://github.com/edolstra/nix-serve/pull/72#issuecomment-4364158372
- https://github.com/NixOS/hydra/pull/1694#issuecomment-4364317384
- https://github.com/NixOS/nix/pull/15783
---
 doc/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 6e96ac1d0c23..4334ca1b6c6d 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -193,6 +193,8 @@
 
 - `keychain` has been updated to 3.x.x, which is a major and breaking rewrite of the program, including its CLI arguments. See [v3](https://github.com/danielrobbins/keychain/releases/tag/3.0.0) release notes for details and migration.
 
+- `nix-serve` is being [deprecated](https://github.com/edolstra/nix-serve/pull/72#issuecomment-4364158372) and is [broken](https://github.com/NixOS/nixpkgs/issues/596437) with nix >= 2.35.0.
+
 - `minio-client` is no longer maintained and scheduled for removal in 27.05.
 
 - `forgejo` has been updated to major version 17, which includes breaking changes. See the [upstream release notes](https://forgejo.org/2026-10-release-v17-0/#breaking-changes) for more details.
