From: =?utf-8?b?0JTQsNC90LjQu9C+INCT0LvQuNC90YHRjNC60LjQuSAoRGFueWxvIEhseW5z?= =?utf-8?b?a3lpKQ==?= <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix typo
Date: Fri, 30 Dec 2016 11:31:53 +0000
Message-ID: <21524.patch.970a09eb741b@nixpkgs.nixlore.dev>
In-Reply-To: <21524@nixpkgs.nixlore.dev>
References: <21524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21524/commits/970a09eb741b773384d2155c0a6fccba188c9072
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 4fc8bf5428f8..fea1c8849537 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -178,7 +178,7 @@ in
         image. It significantly increases image size. Use that when
         you want to be able to keep all the sources needed to build your
         system or when you are going to install the system on a computer
-        with slow on non-existent network connection.
+        with slow or non-existent network connection.
       '';
     };
 
