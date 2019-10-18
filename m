From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Fri, 18 Oct 2019 19:38:10 +0000
Message-ID: <60788.rc336647226@nixpkgs.nixlore.dev>
In-Reply-To: <60788.rc319900524@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.rc319900524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r336647226
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/update.nix b/pkgs/servers/mastodon/update.nix
> @@ -0,0 +1,39 @@
> [...]
> +      owner = "petabyteboy";
> +      repo = "bundix";
> +      rev = "feature/submodules";
> +      sha256 = "1xih4mz1mwba3vrynmgp6h6xnlddjjdhswx94jqrn438jj757145";
> +    };
> +  });
> +
> +in writeScript "update-mastodon" ''

I changed it to a .sh using nix-shell as shebang, which should solve this issue.
