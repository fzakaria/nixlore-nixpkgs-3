From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: link to nixos-hardware with its full address
Date: Tue, 15 Dec 2026 02:09:24 +0000
Message-ID: <602603.patch.8a18bbc133a2@nixpkgs.nixlore.dev>
In-Reply-To: <602603@nixpkgs.nixlore.dev>
References: <602603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602603/commits/8a18bbc133a2e7944bd632dcf4e82b5246066dda
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/packages/linux.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/packages/linux.section.md b/doc/packages/linux.section.md
index 3b12b152c6a5..e408422d3799 100644
--- a/doc/packages/linux.section.md
+++ b/doc/packages/linux.section.md
@@ -153,4 +153,4 @@ The change gets submitted like this:
 
 No new downstream kernels are accepted into nixpkgs. That includes kernels that use the mainline
 sourcetree, but a different configuration. Kernels for extended hardware support should go
-to [nixos-hardware](github.com/NixOS/nixos-hardware) instead.
+to [nixos-hardware](https://github.com/NixOS/nixos-hardware) instead.
