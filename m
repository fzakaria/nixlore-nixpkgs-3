From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metals: init at 0.3.2
Date: Fri, 14 Dec 2018 16:45:36 +0000
Message-ID: <51988.rc241818242@nixpkgs.nixlore.dev>
In-Reply-To: <51988.patch.4dc6d3ff47c4@nixpkgs.nixlore.dev>
References: <51988@nixpkgs.nixlore.dev> <51988.patch.4dc6d3ff47c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51988#discussion_r241818242
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/metals/default.nix b/pkgs/development/tools/metals/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +        -XX:+UseG1GC
> +        -XX:+UseStringDeduplication
> +        -Xss4m
> +        -Xms1G
> +        -Xmx4G
> +        -Dmetals.client=vim-lsc
> +    '';
> +    maintainers = with maintainers; [ ceedubs ];

Please add `coconnor` as a maintainer as well. (that's myself) I'm happy to handle updates in case ceedubs is unavailable or occupied.
