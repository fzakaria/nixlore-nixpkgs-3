From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] planner: unstable-2018-03-25 -> unstable-2019-02-13
Date: Thu, 14 Feb 2019 23:16:50 +0000
Message-ID: <55737.rc257052773@nixpkgs.nixlore.dev>
In-Reply-To: <55737.patch.5cb13523a4f7@nixpkgs.nixlore.dev>
References: <55737@nixpkgs.nixlore.dev> <55737.patch.5cb13523a4f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55737#discussion_r257052773
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/planner/default.nix b/pkgs/applications/office/planner/default.nix
> @@ -7,10 +7,10 @@
> [...]
>  , gnome2
>  , libxslt
> -, python
> +, python2
>  }:
>  
> -let version = "unstable-2018-03-25";
> +let version = "unstable-2019-02-14";

Why did you change the date? The commit was authored on Feb 13 (UTC)

https://gitlab.gnome.org/GNOME/planner/commit/76d31defae4979aa51dd37e8888f61e9a6a51367
