From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SWT reproducibility
Date: Sun, 06 Jun 2021 00:08:35 +0000
Message-ID: <59999.rc646051430@nixpkgs.nixlore.dev>
In-Reply-To: <59999.patch.076a4b662cd7@nixpkgs.nixlore.dev>
References: <59999@nixpkgs.nixlore.dev> <59999.patch.076a4b662cd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59999#discussion_r646051430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/swt/default.nix b/pkgs/development/libraries/java/swt/default.nix
> @@ -1,73 +1,124 @@
> [...]
> +    description = ''
> +      An widget toolkit for Java to access the user-interface
> +      facilities of the operating systems on which it is implemented.
> +    '';
> +    license = lib.licenses.epl10;
> +    maintainers = with lib.maintainers; [ bb010g pSub ];
> +    platforms = lib.platforms.linux;
>    };

Please undo these changes.
