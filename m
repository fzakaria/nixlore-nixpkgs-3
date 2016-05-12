From: =?utf-8?b?0JTQsNC90LjQu9C+INCT0LvQuNC90YHRjNC60LjQuSAoRGFueWxvIEhseW5z?= =?utf-8?b?a3lpKQ==?= <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typo in authorizedKeysFiles
Date: Thu, 12 May 2016 15:01:42 +0000
Message-ID: <15413.patch.bc2fe9f2cd31@nixpkgs.nixlore.dev>
In-Reply-To: <15413@nixpkgs.nixlore.dev>
References: <15413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15413/commits/bc2fe9f2cd3144bfe061801b8cb13b9ca60a1542
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ssh/sshd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 5971a5a250d3..a464733a6a03 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -195,7 +195,7 @@ in
       authorizedKeysFiles = mkOption {
         type = types.listOf types.str;
         default = [];
-        description = "Files from with authorized keys are read.";
+        description = "Files from which authorized keys are read.";
       };
 
       extraConfig = mkOption {
