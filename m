From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: dovenull user should have its own group.
Date: Mon, 22 Oct 2018 20:08:53 +0000
Message-ID: <48834.rc227119975@nixpkgs.nixlore.dev>
In-Reply-To: <48834.rc227118313@nixpkgs.nixlore.dev>
References: <48834@nixpkgs.nixlore.dev> <48834.rc227118313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48834#discussion_r227119975
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -385,7 +385,7 @@
>        virtuoso = 44;
>        #rtkit = 45; # unused
>        dovecot2 = 46;
> -      #dovenull = 47; # unused
> +      dovenull2 = 47;

Ah make sense. I have not spotted that.
