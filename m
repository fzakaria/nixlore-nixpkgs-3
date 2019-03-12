From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musly: init at unstable-2017-04-26
Date: Tue, 12 Mar 2019 14:39:19 +0000
Message-ID: <57389.rc264712844@nixpkgs.nixlore.dev>
In-Reply-To: <57389.patch.9fd4d6cbcb87@nixpkgs.nixlore.dev>
References: <57389@nixpkgs.nixlore.dev> <57389.patch.9fd4d6cbcb87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57389#discussion_r264712844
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

This should be part of a separate commit. Like `maintainers/maintainer-list: Add ggpeti as maintainer`
