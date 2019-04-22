From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Mon, 22 Apr 2019 23:23:46 +0000
Message-ID: <55413.rc277471267@nixpkgs.nixlore.dev>
In-Reply-To: <55413.rc277467636@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev> <55413.rc277467636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#discussion_r277471267
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwaren_rs/default.nix b/nixos/modules/services/security/bitwaren_rs/default.nix
> @@ -0,0 +1,540 @@
> [...]
> +      type = nullOr bool;
> +      default = null;
> +      example = false;
> +      description = ''
> +        Whether to disable the use of an admin token.
> +      '';
> +    };
> +  }

Then I guess we can agree to disagree, because I don't feel comfortable merging a module like this, I don't want anybody to have to maintain such code in the future, adding new options on every new release.
