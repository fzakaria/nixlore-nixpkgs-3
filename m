From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/doc: add services.rayfish to 27.05 release notes
Date: Sun, 13 Dec 2026 11:38:17 +0000
Message-ID: <601808.patch.5a2d525ad63c@nixpkgs.nixlore.dev>
In-Reply-To: <601808@nixpkgs.nixlore.dev>
References: <601808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601808/commits/5a2d525ad63c07bd7eadaf3da7779d73968f3f3c
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2705.section.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 40b8ceebaec2..7d6dfeed293b 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -18,6 +18,7 @@
 
 - [Musivault](https://github.com/Jeanball/Musivault), a web application to catalog and explore your vinyl and CD collection. Available as [services.musivault](#opt-services.musivault.enable).
 
+- [Rayfish](https://rayfish.xyz), a peer-to-peer mesh VPN powered by Iroh. Available as [services.rayfish](#opt-services.rayfish.enable).
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
 
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
