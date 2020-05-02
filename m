From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] genpass: init at 0.4.1
Date: Sat, 02 May 2020 00:42:51 +0000
Message-ID: <86504.rc418795698@nixpkgs.nixlore.dev>
In-Reply-To: <86504.patch.2c873222e7c3@nixpkgs.nixlore.dev>
References: <86504@nixpkgs.nixlore.dev> <86504.patch.2c873222e7c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86504#discussion_r418795698
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1646,6 +1646,12 @@
>      githubId = 1382175;
>      name = "Oliver Matthews";
>    };
> +  cyplo = {

I'd like to humbly request that you split this out to a separate commit, please: `maintainers: add cyplo`

Also, you should be below `cypherpunk2140` -- `h` comes before `l` ;)
