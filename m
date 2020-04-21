From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] engelsystem: init at 3.1.0
Date: Tue, 21 Apr 2020 19:12:02 +0000
Message-ID: <82753.rc412421533@nixpkgs.nixlore.dev>
In-Reply-To: <82753.rc410867618@nixpkgs.nixlore.dev>
References: <82753@nixpkgs.nixlore.dev> <82753.rc410867618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82753#discussion_r412421533
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/engelsystem.nix b/nixos/modules/services/web-apps/engelsystem.nix
> @@ -0,0 +1,171 @@
> [...]
> +          encryption = "tls";
> +          username = "engelsystem@example.com";
> +          password._secret = "/var/keys/engelsystem/mail";
> +        };
> +        autoarrive = true;
> +        min_password_length = 6;
> +        default_locale = "de_DE";
> +      };

I think this is a good example, will use them
