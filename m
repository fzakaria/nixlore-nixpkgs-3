From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python docs: add an example for a virtualenv and pip through nix-shell
Date: Wed, 20 Sep 2017 08:08:32 +0000
Message-ID: <21837.rc139901269@nixpkgs.nixlore.dev>
In-Reply-To: <21837.patch.58613a7eedb9@nixpkgs.nixlore.dev>
References: <21837@nixpkgs.nixlore.dev> <21837.patch.58613a7eedb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21837#discussion_r139901269
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.md b/doc/languages-frameworks/python.md
> @@ -804,6 +804,55 @@ If you want to create a Python environment for development, then the recommended
> [...]
> +    #
> +    python27Full
> +    python27Packages.virtualenv
> +    python27Packages.pip
> +    # the following packages are related to the dependencies of your python 
> +    # project. 
> +    # In this particular example the python modules listed in the 
> +    # requirements.tx require the following packages to be installed locally

```diff
- requirements.tx
+ requirements.txt
```
