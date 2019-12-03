From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update CONTRIBUTING.md to reflect the introduction of issue templates
Date: Tue, 03 Dec 2019 20:47:19 +0000
Message-ID: <74928.rc353413027@nixpkgs.nixlore.dev>
In-Reply-To: <74928.patch.cc4447dab44b@nixpkgs.nixlore.dev>
References: <74928@nixpkgs.nixlore.dev> <74928.patch.cc4447dab44b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74928#discussion_r353413027
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CONTRIBUTING.md b/.github/CONTRIBUTING.md
> @@ -6,9 +6,8 @@ under the terms of [COPYING](../COPYING), which is an MIT-like license.
>  ## Opening issues
>  
>  * Make sure you have a [GitHub account](https://github.com/signup/free)
> -* [Submit an issue](https://github.com/NixOS/nixpkgs/issues) - assuming one does not already exist.
> -  * Clearly describe the issue including steps to reproduce when it is a bug.
> -  * Include information what version of nixpkgs and Nix are you using (nixos-version or git revision).
> +* Search for existing issues on the topic

wording isn't my strongest quality, but:
```suggestion
* Ensure an existing issue doesn't exist
```

" Search for" doesn't really imply an action (e.g. "Search for existing issues on the topic, and open a new one anyway")
