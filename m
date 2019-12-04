From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/python: add pytest-bdd module.
Date: Wed, 04 Dec 2019 16:42:22 +0000
Message-ID: <72495.rc353855977@nixpkgs.nixlore.dev>
In-Reply-To: <72495.rc353840939@nixpkgs.nixlore.dev>
References: <72495@nixpkgs.nixlore.dev> <72495.rc353840939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72495#discussion_r353855977
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3104,6 +3104,12 @@
> [...]
>      name = "Jaakko Luttinen";
>    };
> +  jm2dev = {
> +    email = "jomarcar@gmail.com";
> +    github = "jm2dev";
> +    githubId = 474643;
> +    name = "José Miguel Martínez Carrasco";
> +  };

please reverse the order of the commits:

```
git rebase -i HEAD^^
# switch the two lines
# save
git push --force ...
```
