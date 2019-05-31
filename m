From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dapper: init at v0.4.1
Date: Fri, 31 May 2019 09:05:11 +0000
Message-ID: <62289.rc289311788@nixpkgs.nixlore.dev>
In-Reply-To: <62289@nixpkgs.nixlore.dev>
References: <62289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62289#discussion_r289311788
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3539,6 +3539,10 @@
>      github = "netixx";
>      name = "François Espinet";
>    };
> +  ngerstle = {
> +    email = "ngerstle@gmail.com";
> +    name = "Nicholas Gerstle";
> +  }

Missing `;` breaks eval, also adding an entry to the maintainer-list should be it's own separate commit.
