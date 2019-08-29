From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: update my maintainer information
Date: Thu, 29 Aug 2019 12:15:58 +0000
Message-ID: <67686.rc319035634@nixpkgs.nixlore.dev>
In-Reply-To: <67686.patch.c6011e719255@nixpkgs.nixlore.dev>
References: <67686@nixpkgs.nixlore.dev> <67686.patch.c6011e719255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67686#discussion_r319035634
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1225,11 +1225,15 @@
> [...]
> -  ckampka = {
> +  kampka = {
>      email = "christian@kampka.net";
>      github = "kampka";
>      githubId = 422412;
>      name = "Christian Kampka";
> +    keys = [{
> +      longkeyid = "ed25519/0x1CBE9645DD68E915";

It looks like the commit authoring this change does not match this key ID. is that intentional?
