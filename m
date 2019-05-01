From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bemenu: init at 0.1.0
Date: Wed, 01 May 2019 20:48:58 +0000
Message-ID: <60661.rc280210867@nixpkgs.nixlore.dev>
In-Reply-To: <60661.rc280207338@nixpkgs.nixlore.dev>
References: <60661@nixpkgs.nixlore.dev> <60661.rc280207338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60661#discussion_r280210867
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5540,4 +5540,9 @@
>      github = "tesq0";
>      name = "Mikolaj Galkowski";
>  	};
> +  thiagokokada = {

That one is harder to keep sorted since it's huge, but at least there are attempts. I usually do a dirlist and place it close to the package before or after in the dirlist of where I put it. In this case close to `bb` or `bibletime` or something like that...
