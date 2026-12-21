From: "br4yd" <info@braydmedia.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ente-desktop: document 2.0.0 in the Nixpkgs release notes
Date: Mon, 21 Dec 2026 21:22:06 +0000
Message-ID: <605720.patch.02f2f6aaa010@nixpkgs.nixlore.dev>
In-Reply-To: <605720@nixpkgs.nixlore.dev>
References: <605720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605720/commits/02f2f6aaa010cfef14d4362a52b19ecd7a7430c1
X-GitHub-Login: br4yd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221212206.qRJfEeW4YyW9Skhc2k074lubVDvt5UtFb5U_kBaY4rQ@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 doc/release-notes/rl-2705.section.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index b4631cf489dc..8bd2d71d0b29 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -91,6 +91,9 @@
 
 - `zoom-us`'s `*XdgDesktopPortalSupport` arguments are deprecated in favor of `targetPkgs`.
 
+- `ente-desktop` has been updated to [2.0.0](https://ente.com/blog/photos-desktop-v2/).
+  Navigation has moved to the left sidebar, and Albums and People now have separate pages.
+
 - `opsdroid`'s optional dependencies for connectors, databases and parsers have been moved to `optional-dependencies`
 
 - `godot-mono` now supports using a dotnet version other than the one it was built with. To do so, override `useDotnetFromEnv` to `true` in the package and add your desired dotnet version (or versions using `dotnetCorePackages.combinePackages`) to your build time environment, e.g. in `stdenv.mkDerivation`'s `nativeBuildInputs`.
