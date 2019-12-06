From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.transformers: init at 2.2.1
Date: Fri, 06 Dec 2019 16:23:38 +0000
Message-ID: <75106.rc354915663@nixpkgs.nixlore.dev>
In-Reply-To: <75106.patch.3501d26c9fcf@nixpkgs.nixlore.dev>
References: <75106@nixpkgs.nixlore.dev> <75106.patch.3501d26c9fcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75106#discussion_r354915663
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5187,6 +5187,12 @@
> [...]
>      name = "Sebastian Galkin";
>    };
> +  pashashocky = {
> +    email = "pashashocky@gmail.com";
> +    github = "pashashocky";
> +    githubId = 673857;
> +    name = "Pash Shocky";
> +  };

please make this a separate commit
```
maintainers: add pashashocky
```
