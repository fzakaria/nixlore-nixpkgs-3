From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tamzen: init at 1.11.4
Date: Fri, 15 May 2020 17:54:21 +0000
Message-ID: <87842.rc425959343@nixpkgs.nixlore.dev>
In-Reply-To: <87842.patch.597e2dfb8d1d@nixpkgs.nixlore.dev>
References: <87842@nixpkgs.nixlore.dev> <87842.patch.597e2dfb8d1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87842#discussion_r425959343
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8253,6 +8253,12 @@
> [...]
>      name = "Patrick Winter";
>    };
> +  wishfort36 = {
> +    email = "42300264+wishfort36@users.noreply.github.com";
> +    github = "wishfort36";
> +    githubId = 42300264;
> +    name = "wishfort36";
> +  };

Please make this into a separate commit:

````
maintainers: add wishfort36
```
