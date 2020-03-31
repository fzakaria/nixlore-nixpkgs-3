From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Tue, 31 Mar 2020 23:25:06 +0000
Message-ID: <78810.rc401271799@nixpkgs.nixlore.dev>
In-Reply-To: <78810.rc396771116@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev> <78810.rc396771116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#discussion_r401271799
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -0,0 +1,541 @@
> [...]
> +        '';
> +        default = "/var/lib/mastodon/secrets/vapid-public-key";
> +        type = lib.types.str;
> +      };
> +
> +      localDomain = lib.mkOption {
> +        description = "The domain serving your Mastodon instance.";
> +        default = "social.example.org";

Fixed.
