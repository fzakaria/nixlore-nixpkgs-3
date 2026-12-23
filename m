From: "Sanjeev Kumar" <sanjeevkumar_s@srmap.edu.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] kamel: enable structured attributes
Date: Wed, 23 Dec 2026 05:09:58 +0000
Message-ID: <606277.patch.1cf3508d432c@nixpkgs.nixlore.dev>
In-Reply-To: <606277@nixpkgs.nixlore.dev>
References: <606277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606277/commits/1cf3508d432c4ba39c81987c3fa592c06bccb6bd
X-GitHub-Login: knockknock10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ChatGPT (GPT-6.2)
---
 pkgs/by-name/ka/kamel/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ka/kamel/package.nix b/pkgs/by-name/ka/kamel/package.nix
index 3ef8492d8699..c3b3aad4ce37 100644
--- a/pkgs/by-name/ka/kamel/package.nix
+++ b/pkgs/by-name/ka/kamel/package.nix
@@ -7,6 +7,8 @@
 }:
 
 buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "kamel";
   version = "2.12.0";
 
