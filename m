From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pysnow: init at 0.7.14
Date: Mon, 10 Feb 2020 19:11:27 +0000
Message-ID: <79687.rc377260630@nixpkgs.nixlore.dev>
In-Reply-To: <79687.patch.1a326181a06e@nixpkgs.nixlore.dev>
References: <79687@nixpkgs.nixlore.dev> <79687.patch.1a326181a06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79687#discussion_r377260630
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -357,6 +357,12 @@
> [...]
>      name = "Alec Snyder";
>    };
> +  almac = {
> +    email = "alma.cemerlic@gmail.com";
> +    github = "a1mac";
> +    githubId = 60479013;
> +    name = "Alma Cemerlic";
> +  };

should be a separate commit:
```
maintainers: add almac
```
