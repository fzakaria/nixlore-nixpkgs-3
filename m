From: "ceedubs" <ceedubs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metals: init at 0.3.2
Date: Mon, 17 Dec 2018 04:16:57 +0000
Message-ID: <51988.rc242022357@nixpkgs.nixlore.dev>
In-Reply-To: <51988.rc241818242@nixpkgs.nixlore.dev>
References: <51988@nixpkgs.nixlore.dev> <51988.rc241818242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51988#discussion_r242022357
X-GitHub-Login: ceedubs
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

Done.
