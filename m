From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users:added users.allowLoginless
Date: Sun, 10 Nov 2019 09:34:22 +0000
Message-ID: <73106.rc344481638@nixpkgs.nixlore.dev>
In-Reply-To: <73106.patch.07abf6942f5e@nixpkgs.nixlore.dev>
References: <73106@nixpkgs.nixlore.dev> <73106.patch.07abf6942f5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73106#discussion_r344481638
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -473,15 +475,15 @@ in {
> [...]
> +    users.allowLoginless = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Whether to allow being locked out of your system by not allowing
> +        login to any administrator user.
> +      '';
> +    };  };

Where does this extra brace come from? Please put it where it belongs.
