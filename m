From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dwarf-fortress-packages.dwarf-fortress_0_47_01: init
Date: Fri, 31 Jan 2020 20:24:05 +0000
Message-ID: <78901.c580897113@nixpkgs.nixlore.dev>
In-Reply-To: <78901@nixpkgs.nixlore.dev>
References: <78901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78901#issuecomment-580897113
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, we could also update some of the themes. Here's pheobus which I use:

```patch
diff --git a/pkgs/games/dwarf-fortress/themes/themes.json b/pkgs/games/dwarf-fortress/themes/themes.json
index f2cc4ed3ac7..f4c47cce372 100644
--- a/pkgs/games/dwarf-fortress/themes/themes.json
+++ b/pkgs/games/dwarf-fortress/themes/themes.json
@@ -26,8 +26,8 @@
   },
   {
       "name": "phoebus",
-      "version": "44.10",
-      "sha256": "1fvl5251wzjns159snhw01p214k53vpdlyj7piv545r23q7wg2ji"
+      "version": "47.01",
+      "sha256": "1rf47p6a4f6scpzlmy9q3v1pakdjs06f9aingajpaia44lmjdfn6"
   },
   {
       "name": "obsidian",
```

Happy to make a separate PR if that's easier, let me know.
