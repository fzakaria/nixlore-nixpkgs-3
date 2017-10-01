From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kore: init at 2.0.0
Date: Sun, 01 Oct 2017 18:05:57 +0000
Message-ID: <29989.rc142036409@nixpkgs.nixlore.dev>
In-Reply-To: <29989.rc142035673@nixpkgs.nixlore.dev>
References: <29989@nixpkgs.nixlore.dev> <29989.rc142035673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29989#discussion_r142036409
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/maintainers.nix b/lib/maintainers.nix
> @@ -287,6 +287,7 @@
>    joelmo = "Joel Moberg <joel.moberg@gmail.com>";
>    joelteon = "Joel Taylor <me@joelt.io>";
>    johbo = "Johannes Bornhold <johannes@bornhold.name>";
> +  johnmh = "John M. Harris, Jr. <johnmh@openblox.org>";

That's not ideal, but acceptable. In fact `maintainers.nix` already contains some attributes that are different from GitHub accounts of their owners _and_ conflict with names of accounts of unrelated people who luckily do not contribute to Nix. (I don't remember who exactly.)
