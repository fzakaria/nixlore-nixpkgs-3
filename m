From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdfcpu: init at 0.1.25
Date: Thu, 20 Jun 2019 19:14:57 +0000
Message-ID: <63552.rc295957329@nixpkgs.nixlore.dev>
In-Reply-To: <63552.rc295904882@nixpkgs.nixlore.dev>
References: <63552@nixpkgs.nixlore.dev> <63552.rc295904882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63552#discussion_r295957329
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1353,6 +1353,11 @@
>      github = "domenkozar";
>      name = "Domen Kozar";
>    };
> +  doronbehar = {
> +    email = "me@doronbehar.com";
> +    github = "doronbehar";
> +    name = "Doron Behar";
> +  };

The two separate commits I've had earlier were: 1. maintainer-list and new pdfcpu/default.nix and 2. Update license.

I've uploaded a forced push of first the maintainer update and then the `pdfcpu/default.nix` addition.
