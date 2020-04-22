From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Wed, 22 Apr 2020 21:12:39 +0000
Message-ID: <85810.rc413336595@nixpkgs.nixlore.dev>
In-Reply-To: <85810.r398593305@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.r398593305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r413336595
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -661,6 +661,12 @@
> [...]
>      name = "Arthur Lee";
>    };
> +  arturcygan = {
> +    email = "arczicygan@gmail.com";
> +    github = "arcz";
> +    githubId = 4679721;
> +    name = "Artur Cygan";
> +  };

Please make this into a separate commit:

```
maintainers: add arturcygan
```
