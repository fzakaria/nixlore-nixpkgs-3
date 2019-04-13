From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vim-plugins: Added more vim plugins
Date: Sat, 13 Apr 2019 22:21:29 +0000
Message-ID: <56250.rc275134448@nixpkgs.nixlore.dev>
In-Reply-To: <56250.patch.0dd590aeebc6@nixpkgs.nixlore.dev>
References: <56250@nixpkgs.nixlore.dev> <56250.patch.0dd590aeebc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56250#discussion_r275134448
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4470,6 +4470,11 @@
>      github = "snyh";
>      name = "Xia Bin";
>    };
> +  softinio = {
> +    email = "code@softinio.com";
> +    github = "softinio";
> +    name = "Salar Rahmanian";
> +  };

You should split this change into a separate first commit (in this PR).
