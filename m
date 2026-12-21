From: "Daniel Lazaro" <github@dlazaro.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] update release note to follow documentation style guide
Date: Mon, 21 Dec 2026 18:43:56 +0000
Message-ID: <605649.patch.cd8b52ad1a96@nixpkgs.nixlore.dev>
In-Reply-To: <605649@nixpkgs.nixlore.dev>
References: <605649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605649/commits/cd8b52ad1a9680a596549034024b8367476e2389
X-GitHub-Login: dnlzro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 0128f02ae977..e3c10aaa8fb9 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -37,7 +37,7 @@
 - `secretive` has been updated from 3.0.4 to 4.0.0, which requires macOS 15 or later. See the [upstream release notes](https://github.com/maxgoedjen/secretive/releases/tag/v4.0.0).
 
 - `terraform-providers.trozz_pocketid` has been replaced by `terraform-providers.pocket-id_pocketid`, since the provider has migrated to the `pocket-id/pocketid` registry address.
-  The new attribute starts at 3.1.0, which only supports Pocket ID v3. You should stay on provider 2.x if your server is still on Pocket ID v2.
+  The new attribute starts at 3.1.0, which only supports Pocket ID v3. Stay on provider 2.x if your server is still on Pocket ID v2.
   API keys now need scopes for the resources they manage, and several `pocketid_application_config` attributes were removed.
   See the [upstream pull request](https://github.com/pocket-id/terraform-provider-pocketid/pull/140) for details.
 
