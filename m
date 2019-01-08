From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] readline8,bash5: init
Date: Tue, 08 Jan 2019 15:58:44 +0000
Message-ID: <53628.rc246051164@nixpkgs.nixlore.dev>
In-Reply-To: <53628.patch.26c7c59c0d4c@nixpkgs.nixlore.dev>
References: <53628@nixpkgs.nixlore.dev> <53628.patch.26c7c59c0d4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53628#discussion_r246051164
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.0.nix b/pkgs/shells/bash/5.0.nix
> @@ -0,0 +1,127 @@
> [...]
> +      Bash without modification.
> +    '';
> +
> +    license = licenses.gpl3Plus;
> +
> +    platforms = platforms.all;
> +
> +    maintainers = [ maintainers.peti ];

You might want to have your own name here instead
