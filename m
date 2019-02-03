From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Sun, 03 Feb 2019 21:30:54 +0000
Message-ID: <54425.rc253320427@nixpkgs.nixlore.dev>
In-Reply-To: <54425@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r253320427
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sr-ht/builds.nix b/nixos/modules/services/misc/sr-ht/builds.nix
> @@ -0,0 +1,183 @@
> [...]
> +
> +          Assuming doas.conf looks something like this:
> +
> +          permit nopass builds as docker cmd /var/lib/images/control
> +
> +          For more information about the security model of builds.sr.ht, visit the wiki:
> +
> +          https://man.sr.ht/builds.sr.ht/security

This URL doesn't exist?
