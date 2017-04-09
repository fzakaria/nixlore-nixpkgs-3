From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fix field alignment
Date: Sun, 09 Apr 2017 18:24:31 +0000
Message-ID: <24777.patch.83fa2dc36998@nixpkgs.nixlore.dev>
In-Reply-To: <24777@nixpkgs.nixlore.dev>
References: <24777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24777/commits/83fa2dc369986bbdadfdf8cb597bf63702b73248
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mailreaders/notmuch/mutt.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/notmuch/mutt.nix b/pkgs/applications/networking/mailreaders/notmuch/mutt.nix
index 30fa3f18cd82..410e5e10ceb6 100644
--- a/pkgs/applications/networking/mailreaders/notmuch/mutt.nix
+++ b/pkgs/applications/networking/mailreaders/notmuch/mutt.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     inherit version;
     description = "Mutt support for notmuch";
     homepage    = https://notmuchmail.org/;
-    license = with licenses; gpl3;
+    license     = with licenses; gpl3;
     maintainers = with maintainers; [ peterhoeg ];
     platforms   = platforms.unix;
   };
