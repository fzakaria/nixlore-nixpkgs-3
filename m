From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moinmoin: init module
Date: Fri, 18 Oct 2019 01:30:16 +0000
Message-ID: <68327.rc336289729@nixpkgs.nixlore.dev>
In-Reply-To: <68327.r303620211@nixpkgs.nixlore.dev>
References: <68327@nixpkgs.nixlore.dev> <68327.r303620211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68327#discussion_r336289729
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/moin.nix b/nixos/modules/services/web-apps/moin.nix
> @@ -0,0 +1,291 @@
> [...]
> +            example = "FrontPage";
> +            description = ''
> +              Front page name. Set this to something like <literal>FrontPage</literal> once languages are
> +              configured.
> +            '';
> +          };
> +
> +          superUsers = mkOption {

I assume that `moinmoin` doesn't actually go ahead and create these users... it might be worth a quick mention that the sysadmin must create the account first.
