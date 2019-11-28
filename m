From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tesserocr: init at 2.5.0
Date: Thu, 28 Nov 2019 00:04:58 +0000
Message-ID: <74389.rc351542177@nixpkgs.nixlore.dev>
In-Reply-To: <74389.patch.aca3aac38458@nixpkgs.nixlore.dev>
References: <74389@nixpkgs.nixlore.dev> <74389.patch.aca3aac38458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74389#discussion_r351542177
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4666,6 +4666,12 @@
> [...]
>      name = "Francis St-Amour";
>    };
> +  mtrsk = {
> +    email = "marcos.schonfinkel@protonmail.com";
> +    github = "mtrsk";
> +    githubId = 16356569;
> +    name = "Marcos Benevides";
> +  };

please split this out into a different commit:
```
maintainers: add mtrsk
```
