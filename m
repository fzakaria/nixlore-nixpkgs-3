From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adapta-gtk-theme: 3.94.0.132 -> 3.95.0.1
Date: Mon, 01 Oct 2018 21:20:03 +0000
Message-ID: <47610.rc221760412@nixpkgs.nixlore.dev>
In-Reply-To: <47610.patch.44fd8cc5be35@nixpkgs.nixlore.dev>
References: <47610@nixpkgs.nixlore.dev> <47610.patch.44fd8cc5be35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47610#discussion_r221760412
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/themes/adapta/default.nix b/pkgs/misc/themes/adapta/default.nix
> @@ -1,14 +1,30 @@
> [...]
> +, enableXfce ? true
> +, enableMate ? true
> +, enableOpenbox ? true
> +, enableGtkNext ? false
> +, enablePlank ? false
> +, enableTelegram ? false
> +, enableTweetdeck ? false
> +, withSelectionColor ? null   # Primary color for 'selected-items' (Default: #3F51B5 = Indigo500)

Please don't align the comments
