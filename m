From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dyalog: update license url
Date: Wed, 16 Dec 2026 16:19:20 +0000
Message-ID: <603254.patch.a792e50731b3@nixpkgs.nixlore.dev>
In-Reply-To: <603254@nixpkgs.nixlore.dev>
References: <603254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603254/commits/a792e50731b3045a9e53da1d678a1f0d081c08a3
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
