From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdfcpu: init at 0.1.25
Date: Thu, 20 Jun 2019 17:03:23 +0000
Message-ID: <63552.rc295904882@nixpkgs.nixlore.dev>
In-Reply-To: <63552.patch.f07813f02d9b@nixpkgs.nixlore.dev>
References: <63552@nixpkgs.nixlore.dev> <63552.patch.f07813f02d9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63552#discussion_r295904882
X-GitHub-Login: kalbasit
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

You had it correct earlier, this should remain in a separate commit. Also PR title needs updating, thx!
