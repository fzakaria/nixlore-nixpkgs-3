From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Tue, 08 Jan 2019 03:32:58 +0000
Message-ID: <53416.rc245868874@nixpkgs.nixlore.dev>
In-Reply-To: <53416.r190079649@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.r190079649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r245868874
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/funkwhale/funkwhale.nix b/nixos/modules/services/web-apps/funkwhale/funkwhale.nix
> @@ -0,0 +1,329 @@
> [...]
> +          By default, funkwhale will output emails sent to stdout
> +          here are a few examples for this setting
> +          consolemail://         # output emails to console (the default)
> +          dummymail://          # disable email sending completely
> +          On a production instance, you'll usually want to use an external SMTP server:
> +          smtp://user@:password@youremail.host:25
> +          smtp+ssl://user@:password@youremail.host:465
> +          smtp+tls://user@:password@youremail.host:587

Can you link to the upstream docs here?
