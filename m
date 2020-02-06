From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] icepeak: init at 0.7.2
Date: Thu, 06 Feb 2020 20:03:01 +0000
Message-ID: <79155.rc376053034@nixpkgs.nixlore.dev>
In-Reply-To: <79155.patch.77961471bae0@nixpkgs.nixlore.dev>
References: <79155@nixpkgs.nixlore.dev> <79155.patch.77961471bae0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79155#discussion_r376053034
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6025,6 +6025,12 @@
> [...]
>      name = "Roland Koebler";
>    };
> +  rkrzr = {
> +    email = "ops+nixpkgs@channable.com";
> +    github = "rkrzr";
> +    githubId = 82817;
> +    name = "Robert Kreuzer";
> +  };

the commit for this should be:
```
maintainers: add rkrzr
```
