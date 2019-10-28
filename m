From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos manual: have a toc for each part and chapter
Date: Mon, 28 Oct 2019 11:15:05 +0000
Message-ID: <72157.patch.2fef053d050d@nixpkgs.nixlore.dev>
In-Reply-To: <72157@nixpkgs.nixlore.dev>
References: <72157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72157/commits/2fef053d050d24b1c5f19148519d8a2ca6f05588
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to be inline with the Nixpkgs manual. This makes navigating to
particular sections easier.
---
 nixos/doc/manual/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index a39ed7b8f7c0..6ca75f869f45 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -69,7 +69,6 @@ let
     "--param chunk.section.depth 0"
     "--param chunk.first.sections 1"
     "--param use.id.as.filename 1"
-    "--stringparam generate.toc 'book toc appendix toc'"
     "--stringparam chunk.toc ${toc}"
   ];
 
