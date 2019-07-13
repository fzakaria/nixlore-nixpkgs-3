From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chronograf: init at 1.7.11
Date: Sat, 13 Jul 2019 12:46:01 +0000
Message-ID: <64703.rc303204185@nixpkgs.nixlore.dev>
In-Reply-To: <64703.patch.b2c06a09c5b5@nixpkgs.nixlore.dev>
References: <64703@nixpkgs.nixlore.dev> <64703.patch.b2c06a09c5b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64703#discussion_r303204185
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3614,6 +3614,11 @@
>      github = "neeasade";
>      name = "Nathan Isom";
>    };
> +  nefix = {

Please include in a separate commit before adding the package & service.
