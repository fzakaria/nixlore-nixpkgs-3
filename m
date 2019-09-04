From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Wed, 04 Sep 2019 09:32:48 +0000
Message-ID: <65397.rc320663677@nixpkgs.nixlore.dev>
In-Reply-To: <65397@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r320663677
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -692,6 +692,11 @@
>      githubId = 135230;
>      name = "Aycan iRiCAN";
>    };
> +  b42 = {
> +    email = "martin@martinmilata.cz";
> +    github = "mmilata";

Since https://github.com/NixOS/nixpkgs/pull/66361 you need to provide `githubId` as well, see the comment at the top of this file.
