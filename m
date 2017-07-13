From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grammalecte: 0.5.17 -> 0.5.17.2
Date: Thu, 13 Jul 2017 12:59:55 +0000
Message-ID: <27190.rc127208768@nixpkgs.nixlore.dev>
In-Reply-To: <27190.patch.afbbd8441f12@nixpkgs.nixlore.dev>
References: <27190@nixpkgs.nixlore.dev> <27190.patch.afbbd8441f12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27190#discussion_r127208768
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grammalecte/spellchecker.patch b/pkgs/development/python-modules/grammalecte/spellchecker.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/spellchecker.py
> ++++ b/spellchecker.py
> +@@ -2,7 +2,7 @@
> + # Wrapper for the IBDAWG class.
> + # Useful to check several dictionaries at once.
> + 
> +-import ibdawg
> ++from grammalecte import ibdawg

Is there reason, why this is not upstream?
