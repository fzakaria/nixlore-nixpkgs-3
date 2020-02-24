From: "haskelious" <haskelious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metastore: init at 1.1.2
Date: Mon, 24 Feb 2020 12:57:07 +0000
Message-ID: <80914.rc383248954@nixpkgs.nixlore.dev>
In-Reply-To: <80914.rc383090318@nixpkgs.nixlore.dev>
References: <80914@nixpkgs.nixlore.dev> <80914.rc383090318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80914#discussion_r383248954
X-GitHub-Login: haskelious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6790,6 +6790,12 @@
> [...]
>      name = "Severen Redwood";
>    };
> +  sstef = {
> +    email = "stephane@nix.frozenid.net";
> +    github = "fkstef";
> +    githubId = 8668915;
> +    name = "Stephane Schitter";
> +  };

I moved this part to this pull request: https://github.com/NixOS/nixpkgs/pull/80954
