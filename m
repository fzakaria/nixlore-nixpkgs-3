From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] dwarf-fortress-wrapper: make data/dipscript writable
Date: Mon, 15 Feb 2016 12:18:04 +0000
Message-ID: <13005.patch.8abdc4902750@nixpkgs.nixlore.dev>
In-Reply-To: <13005@nixpkgs.nixlore.dev>
References: <13005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13005/commits/8abdc490275001f27ead18f4b5eaede8e23085e1
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dwarf-fortress/wrapper/dwarf-fortress-init.in | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/dwarf-fortress/wrapper/dwarf-fortress-init.in b/pkgs/games/dwarf-fortress/wrapper/dwarf-fortress-init.in
index c5157e82d8a5..093dae562c24 100644
--- a/pkgs/games/dwarf-fortress/wrapper/dwarf-fortress-init.in
+++ b/pkgs/games/dwarf-fortress/wrapper/dwarf-fortress-init.in
@@ -40,3 +40,4 @@ forcecopy_path data/index
 # For some reason, it's needed to be writable...
 forcecopy_path data/announcement
 forcecopy_path data/help
+forcecopy_path data/dipscript
