From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainloop: Init at 1.12.1
Date: Thu, 28 Jun 2018 20:31:44 +0000
Message-ID: <42740.rc198975980@nixpkgs.nixlore.dev>
In-Reply-To: <42740.patch.f3a095dbd2c4@nixpkgs.nixlore.dev>
References: <42740@nixpkgs.nixlore.dev> <42740.patch.f3a095dbd2c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42740#discussion_r198975980
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rainloop/default.nix b/pkgs/servers/rainloop/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "Simple, modern & fast web-based email client";
> +    homepage = "https://www.rainloop.net";
> +    downloadPage = "https://github.com/RainLoop/rainloop-webmail/releases";
> +    license = licenses.agpl3;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ das_j ];
> +  };

Can you add a `common` function like here? https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/sql/postgresql/default.nix
