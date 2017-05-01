From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nullmailer + service: init at 2.0
Date: Mon, 01 May 2017 10:26:07 +0000
Message-ID: <25381.rc114115046@nixpkgs.nixlore.dev>
In-Reply-To: <25381.patch.4338f096f59a@nixpkgs.nixlore.dev>
References: <25381@nixpkgs.nixlore.dev> <25381.patch.4338f096f59a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25381#discussion_r114115046
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -241,11 +241,12 @@
> [...]
>    ./services/mail/postgrey.nix
> -  ./services/mail/spamassassin.nix
> -  ./services/mail/rspamd.nix
> +  ./services/mail/postsrsd.nix
>    ./services/mail/rmilter.nix
> +  ./services/mail/rspamd.nix
> +  ./services/mail/spamassassin.nix
> +  ./services/mail/nullmailer.nix

nullmailer could be inserted sorted
