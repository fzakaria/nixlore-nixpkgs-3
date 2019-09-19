From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webmacs: init at version 0.8
Date: Thu, 19 Sep 2019 11:37:31 +0000
Message-ID: <69088.rc326126676@nixpkgs.nixlore.dev>
In-Reply-To: <69088.patch.485adfa7bdd8@nixpkgs.nixlore.dev>
References: <69088@nixpkgs.nixlore.dev> <69088.patch.485adfa7bdd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69088#discussion_r326126676
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2798,6 +2798,10 @@
>      githubId = 26877687;
>      name = "Yurii Izorkin";
>    };
> +  jacg = {
> +      name = "Jacek Generowicz";

You need to include a `githubId` here
