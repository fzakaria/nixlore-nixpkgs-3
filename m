From: "jm2dev" <jm2dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/python: add pytest-bdd module.
Date: Wed, 04 Dec 2019 16:55:50 +0000
Message-ID: <72495.rc353864324@nixpkgs.nixlore.dev>
In-Reply-To: <72495.rc353840939@nixpkgs.nixlore.dev>
References: <72495@nixpkgs.nixlore.dev> <72495.rc353840939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72495#discussion_r353864324
X-GitHub-Login: jm2dev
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

Output of `git log --oneline` after following your instructions (and pushing to gh):

```
0bced444e7f (HEAD -> pytest-bdd, origin/pytest-bdd) pythonPackages.pytest-bdd: init at 3.2.1
b1601d57ec9 maintainers: add jm2dev
```

though github web doesn't show this way.
