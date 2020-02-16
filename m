From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colorz: init at 1.0.3
Date: Sun, 16 Feb 2020 01:28:47 +0000
Message-ID: <80188.rc379867955@nixpkgs.nixlore.dev>
In-Reply-To: <80188.patch.9f1010069757@nixpkgs.nixlore.dev>
References: <80188@nixpkgs.nixlore.dev> <80188.patch.9f1010069757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80188#discussion_r379867955
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6620,6 +6620,12 @@
> [...]
>      name = "Jakub Skrzypnik";
>    };
> +  skykanin = {
> +    email = "skykanin@users.noreply.github.com";
> +    github = "skykanin";
> +    githubId = 3789764;
> +    name = "skykanin";
> +  };

should be a separate commit:
```
maintainers: add skykanin
```
