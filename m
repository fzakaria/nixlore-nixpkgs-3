From: "Jan Path" <jan@jpath.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix invalid sentence in doc
Date: Sun, 08 Jul 2018 17:39:04 +0000
Message-ID: <43228.patch.8d8c44f04d4d@nixpkgs.nixlore.dev>
In-Reply-To: <43228@nixpkgs.nixlore.dev>
References: <43228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43228/commits/8d8c44f04d4d8adc427c37526f86452e172f788a
X-GitHub-Login: juliapath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/introduction.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/introduction.chapter.md b/doc/introduction.chapter.md
index 8b03221c64b1..6abdc2714e2c 100644
--- a/doc/introduction.chapter.md
+++ b/doc/introduction.chapter.md
@@ -30,7 +30,7 @@ Packages, including the Nix packages collection, are distributed through
 distributed for users of Nix on non-NixOS distributions through the channel
 `nixpkgs`. Users of NixOS generally use one of the `nixos-*` channels, e.g.
 `nixos-16.03`, which includes all packages and modules for the stable NixOS
-16.03. The purpose of stable NixOS releases are generally only given
+16.03. Stable NixOS releases are generally only given
 security updates. More up to date packages and modules are available via the
 `nixos-unstable` channel.
 
