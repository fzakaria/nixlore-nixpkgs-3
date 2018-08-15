From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimic: init at 1.2.0.2
Date: Wed, 15 Aug 2018 12:48:19 +0000
Message-ID: <44961.rc210256597@nixpkgs.nixlore.dev>
In-Reply-To: <44961.patch.69e96f65ed8a@nixpkgs.nixlore.dev>
References: <44961@nixpkgs.nixlore.dev> <44961.patch.69e96f65ed8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44961#discussion_r210256597
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2867,6 +2867,16 @@
> [...]
> +    github = "noneucat";
> +    name = "Andy Chun";
> +  };
> +  nonfreeblob = {
> +    email = "nonfreeblob@yandex.com";
> +    github = "nonfreeblob";
> +    name = "nonfreeblob";
> +  };

This needs to be fixed now too, merge conflict resolved wrongly.
