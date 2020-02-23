From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liberfa: init at 1.7.0
Date: Sun, 23 Feb 2020 18:26:00 +0000
Message-ID: <79842.rc383027141@nixpkgs.nixlore.dev>
In-Reply-To: <79842.patch.b621677c8828@nixpkgs.nixlore.dev>
References: <79842@nixpkgs.nixlore.dev> <79842.patch.b621677c8828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79842#discussion_r383027141
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4520,6 +4520,11 @@
>      github = "minijackson";
>      name = "Rémi Nicole";
>    };
> +  mir06 = {
> +    email = "armin.leuprecht@uni-graz.at";
> +    githup = "mir06";
> +    name = "Armin Leuprecht

Fix ofborg eval error:

```suggestion
    name = "Armin Leuprecht";
```
