From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alsaequal: init at 0.6
Date: Mon, 09 Mar 2020 09:52:02 +0000
Message-ID: <82003.rc389555888@nixpkgs.nixlore.dev>
In-Reply-To: <82003.rc389552559@nixpkgs.nixlore.dev>
References: <82003@nixpkgs.nixlore.dev> <82003.rc389552559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82003#discussion_r389555888
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8173,6 +8173,10 @@
>      githubId = 474343;
>      name = "Xavier Zwirtz";
>    };
> +  ymeister = {
> +    name = "Yuri Meister";
> +    email = "47071325+ymeister@users.noreply.github.com";

You can use https://caius.github.io/github_id/ for the `githubId` attribute.
