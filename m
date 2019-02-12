From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoist: init at 0.13.1
Date: Tue, 12 Feb 2019 00:07:01 +0000
Message-ID: <55564.rc255748787@nixpkgs.nixlore.dev>
In-Reply-To: <55564.patch.5e06e38a4357@nixpkgs.nixlore.dev>
References: <55564@nixpkgs.nixlore.dev> <55564.patch.5e06e38a4357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55564#discussion_r255748787
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/todoist/default.nix b/pkgs/applications/misc/todoist/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  goDeps = ./deps.nix;
> +
> +  meta = {
> +    homepage = https://github.com/sachaos/todoist;
> +    description = "Todoist CLI Client";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.unix;
> +  };

The package itself seems fine, but any reason you don't want to take maintainership for this? :)
