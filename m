From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Remove obsolete comment
Date: Thu, 31 Jan 2019 06:40:36 +0000
Message-ID: <54978.patch.0c0aae60cf30@nixpkgs.nixlore.dev>
In-Reply-To: <54978@nixpkgs.nixlore.dev>
References: <54978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54978/commits/0c0aae60cf3024f4b7a26e8528ed5c936430c656
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/update-luarocks-packages | 2 --
 1 file changed, 2 deletions(-)

diff --git a/maintainers/scripts/update-luarocks-packages b/maintainers/scripts/update-luarocks-packages
index ec058e6a0a69..aa922c19860f 100755
--- a/maintainers/scripts/update-luarocks-packages
+++ b/maintainers/scripts/update-luarocks-packages
@@ -54,8 +54,6 @@ done
 
 GENERATED_NIXFILE="$1"
 
-# read returns a non-zero return code when it reaches EOF
-# so disable the checks just for the 2 read
 HEADER="
 /* ${GENERATED_NIXFILE} is an auto-generated file -- DO NOT EDIT!
 Regenerate it with:
