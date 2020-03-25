From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioinflux: init at 0.9.0
Date: Wed, 25 Mar 2020 02:04:21 +0000
Message-ID: <70840.rc397568227@nixpkgs.nixlore.dev>
In-Reply-To: <70840.patch.a540820a7091@nixpkgs.nixlore.dev>
References: <70840@nixpkgs.nixlore.dev> <70840.patch.a540820a7091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70840#discussion_r397568227
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3778,6 +3778,12 @@
> [...]
>      name = "Nathaniel Baxter";
>    };
> +  liamdiprose = {
> +    email = "liam@liamdiprose.com";
> +    github = "liamdiprose";
> +    githubId = 1769386;
> +    name = "Liam Diprose";
> +  };

this should be a separate commit
