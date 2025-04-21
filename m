From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/doc/rl-2705: new module ddns-go
Date: Mon, 21 Apr 2025 17:24:26 +0000
Message-ID: <400571.patch.cc9804b15249@nixpkgs.nixlore.dev>
In-Reply-To: <400571@nixpkgs.nixlore.dev>
References: <400571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400571/commits/cc9804b152490248d7074d1fffc0b4126fec6f15
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2705.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 14bb6a22e7be..609b77899a90 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -22,6 +22,8 @@
 
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
+- [DDNS-Go](https://github.com/jeessy2/ddns-go), a simple and easy to use DDNS service. Available as [services.ddns-go](#opt-services.ddns-go.enable).
+
 - [Musivault](https://github.com/Jeanball/Musivault), a web application to catalog and explore your vinyl and CD collection. Available as [services.musivault](#opt-services.musivault.enable).
 
 - [Nightjar](https://rubylight.de/nightjar/), a game streaming client for Moonlight-compatible hosts. Available as [programs.nightjar](#opt-programs.nightjar.enable).
