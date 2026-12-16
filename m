From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dyalog: update license url
Date: Wed, 16 Dec 2026 16:58:11 +0000
Message-ID: <603272.patch.5c0854133540@nixpkgs.nixlore.dev>
In-Reply-To: <603272@nixpkgs.nixlore.dev>
References: <603272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603272/commits/5c085413354007dd121a08c14bb0ba2fb046b776
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a792e50731b3045a9e53da1d678a1f0d081c08a3)
---
 pkgs/by-name/dy/dyalog/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dy/dyalog/package.nix b/pkgs/by-name/dy/dyalog/package.nix
index fcd8ac944c60..bcc427a57eaf 100644
--- a/pkgs/by-name/dy/dyalog/package.nix
+++ b/pkgs/by-name/dy/dyalog/package.nix
@@ -35,7 +35,7 @@ let
 
   makeWrapperArgs = lib.optional dotnetSupport "--set DOTNET_ROOT ${dotnetCorePackages.sdk_8_0-source}/share/dotnet";
 
-  licenseUrl = "https://www.dyalog.com/uploads/documents/Developer_Software_Licence.pdf";
+  licenseUrl = "https://www.dyalog.com/uploads/documents/dyalog-software-licence-agreement.pdf";
 
   licenseDisclaimer = ''
     Dyalog is a licenced software. Dyalog licences do not include a licence to distribute Dyalog with your work.
