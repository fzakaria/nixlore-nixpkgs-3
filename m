From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] worker: init at 3.8.5
Date: Sun, 12 Feb 2017 22:27:40 +0000
Message-ID: <22716.rc100706488@nixpkgs.nixlore.dev>
In-Reply-To: <22716.patch.a77705748bf8@nixpkgs.nixlore.dev>
References: <22716@nixpkgs.nixlore.dev> <22716.patch.a77705748bf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22716#discussion_r100706488
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/maintainers.nix b/lib/maintainers.nix
> @@ -336,6 +336,7 @@
>    Nate-Devv = "Nathan Moore <natedevv@gmail.com>";
>    nathan-gs = "Nathan Bijnens <nathan@nathan.gs>";
>    nckx = "Tobias Geerinckx-Rice <tobias.geerinckx.rice@gmail.com>";
> +  ndowens = "Nathan Owens <ndowens04@gmail.com";

not sure, but the `>` might be needed to make notifications from hydra work when something breaks.
