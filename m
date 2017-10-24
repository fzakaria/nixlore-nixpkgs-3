From: "Dan Peebles" <pumpkin@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] DO NOT MERGE
Date: Tue, 24 Oct 2017 20:16:57 +0000
Message-ID: <30777.patch.85589b80e81d@nixpkgs.nixlore.dev>
In-Reply-To: <30777@nixpkgs.nixlore.dev>
References: <30777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30777/commits/85589b80e81d5839cc91eb6be2cc3f7c041b760a
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 02da3829c5ae..5d5d28c3c369 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -7,6 +7,7 @@ fi
 
 : ${outputs:=out}
 
+# This will rebuild EVERYTHING
 
 ######################################################################
 # Hook handling.
