From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snippetpixie: init at 1.2.2
Date: Wed, 11 Dec 2019 10:39:58 +0000
Message-ID: <75472.rc356521898@nixpkgs.nixlore.dev>
In-Reply-To: <75472.patch.374d587e73f6@nixpkgs.nixlore.dev>
References: <75472@nixpkgs.nixlore.dev> <75472.patch.374d587e73f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75472#discussion_r356521898
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/snippetpixie/default.nix b/pkgs/tools/text/snippetpixie/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +      Save your often used text snippets and then expand them whenever you type their abbreviation.
> +
> +      For example:- "spr`" expands to "Snippet Pixie rules!"
> +    '';
> +    homepage    = https://www.snippetpixie.com;
> +    license     = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ ianmjones ];
> +    platforms   = platforms.linux;

Can we not align these vertically?
I believe https://nixos.org/nixpkgs/manual/#chap-conventions feigns this, but it's largely discouraged.
