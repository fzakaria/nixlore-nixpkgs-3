From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitAndTools.gitin: init at 0.27.8
Date: Mon, 27 Apr 2020 15:37:02 +0000
Message-ID: <86070.rc415919647@nixpkgs.nixlore.dev>
In-Reply-To: <86070.patch.0b9117cc3404@nixpkgs.nixlore.dev>
References: <86070@nixpkgs.nixlore.dev> <86070.patch.0b9117cc3404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86070#discussion_r415919647
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3963,6 +3963,12 @@
> [...]
>      name = "Ahmed Kamal";
>    };
> +  kimat = {
> +    email = "mail@kimat.org";
> +    github = "kimat";
> +    githubId = 3081769;
> +    name = "Kimat Boven";
> +  };

This usually goes to a separate commit with the message:

```
maintainers: add kimat
```
