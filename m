From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smimesign: init at v0.0.13
Date: Wed, 03 Jul 2019 07:52:15 +0000
Message-ID: <64163.rc299820776@nixpkgs.nixlore.dev>
In-Reply-To: <64163.patch.d7bdab7ac871@nixpkgs.nixlore.dev>
References: <64163@nixpkgs.nixlore.dev> <64163.patch.d7bdab7ac871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64163#discussion_r299820776
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1570,6 +1570,11 @@
>      github = "endgame";
>      name = "Jack Kelly";
>    };
> +  enorris = {
> +      name = "Eric Norris";
> +      email = "erictnorris@gmail.com";
> +      github = "ericnorris";
> +  };

Please move this hunk to a new commit (the first in your series).
