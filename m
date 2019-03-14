From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musly: init at unstable-2017-04-26
Date: Thu, 14 Mar 2019 16:56:47 +0000
Message-ID: <57389.rc265669296@nixpkgs.nixlore.dev>
In-Reply-To: <57389.rc264712844@nixpkgs.nixlore.dev>
References: <57389@nixpkgs.nixlore.dev> <57389.rc264712844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57389#discussion_r265669296
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1765,6 +1765,11 @@
>      github = "Gerschtli";
>      name = "Tobias Happ";
>    };
> +  ggpeti = {

@ggPeti If it breaks checks we'd just have to re-eval them, and breaking them is probably not your fault. We'd prefer if it's separate since the commits become more independent.
