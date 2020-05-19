From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda cubical
Date: Tue, 19 May 2020 07:58:43 +0000
Message-ID: <76994.rc427103329@nixpkgs.nixlore.dev>
In-Reply-To: <76994.patch.996eb30e2d66@nixpkgs.nixlore.dev>
References: <76994@nixpkgs.nixlore.dev> <76994.patch.996eb30e2d66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76994#discussion_r427103329
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6700,6 +6700,11 @@
>      githubId = 889991;
>      name = "Ryan Artecona";
>    };
> +  ryanorendorff = {
> +    email = "12442942+ryanorendorff@users.noreply.github.com";

I believe you need a `githubId` field
