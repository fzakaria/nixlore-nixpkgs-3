From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.soundcard: init at 0.3.3
Date: Fri, 27 Mar 2020 17:58:56 +0000
Message-ID: <83065.rc399445686@nixpkgs.nixlore.dev>
In-Reply-To: <83065.patch.b07b228cfc0c@nixpkgs.nixlore.dev>
References: <83065@nixpkgs.nixlore.dev> <83065.patch.b07b228cfc0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83065#discussion_r399445686
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5488,6 +5488,11 @@
>      githubId = 1538622;
>      name = "Michael Reilly";
>    };
> +  onny = {
> +    email = "onny@project-insanity.org";
> +    github = "onny";
> +    name = "Jonas Heinrich";
> +  };

please make into a separate commit and add githubId
```
maintainers: add onny
```
