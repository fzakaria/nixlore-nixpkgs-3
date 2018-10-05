From: "Emmanuel Rosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update CONTRIBUTING.md
Date: Fri, 05 Oct 2018 14:13:10 +0000
Message-ID: <47916.patch.002309c3fa42@nixpkgs.nixlore.dev>
In-Reply-To: <47916@nixpkgs.nixlore.dev>
References: <47916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47916/commits/002309c3fa42ac380715d93ae7520688e454cb66
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a note regarding the naming of binary packages for which the source code is available.
---
 .github/CONTRIBUTING.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.github/CONTRIBUTING.md b/.github/CONTRIBUTING.md
index 576beb18de6a..d7713fb6c580 100644
--- a/.github/CONTRIBUTING.md
+++ b/.github/CONTRIBUTING.md
@@ -39,6 +39,8 @@ under the terms of [COPYING](../COPYING), which is an MIT-like license.
   * If there is no upstream license, `meta.license` should default to `stdenv.lib.licenses.unfree`.
 * `meta.maintainers` must be set.
 
+If the project can be compiled from source but the package uses a binary distribution, add a `-bin` suffix to the package name and create alias (ex. `firefox = firefox-bin`). This acts as a placeholder for future work to build the project from source. 
+
 See the nixpkgs manual for more details on [standard meta-attributes](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes) and on how to [submit changes to nixpkgs](https://nixos.org/nixpkgs/manual/#chap-submitting-changes).
 
 ## Writing good commit messages
