From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r8125: init at 9.003.02
Date: Fri, 06 Mar 2020 00:36:12 +0000
Message-ID: <81835.rc388646100@nixpkgs.nixlore.dev>
In-Reply-To: <81835.patch.d9ddd11a1193@nixpkgs.nixlore.dev>
References: <81835@nixpkgs.nixlore.dev> <81835.patch.d9ddd11a1193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81835#discussion_r388646100
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5881,6 +5881,12 @@
> [...]
>      name = "Danny Bautista";
>    };
> +  peelz = {
> +    email = "peelz.dev+nixpkgs@gmail.com";
> +    github = "louistakepillz";
> +    githubId = 920910;
> +    name = "peelz";
> +  };

can you add this as part of another commit:
```
maintainers: add peelz
```
I should have caught this in my first pass, sorry
