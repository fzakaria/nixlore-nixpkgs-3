From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/magic-wormhole-mailbox-server: init
Date: Tue, 31 Mar 2020 14:30:27 +0000
Message-ID: <83768.rc400960275@nixpkgs.nixlore.dev>
In-Reply-To: <83768.rc400900758@nixpkgs.nixlore.dev>
References: <83768@nixpkgs.nixlore.dev> <83768.rc400900758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83768#discussion_r400960275
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -394,6 +394,7 @@
>    ./services/mail/mailcatcher.nix
>    ./services/mail/mailhog.nix
>    ./services/mail/mailman.nix
> +  ./services/mail/magic-wormhole-mailbox-server.nix

Of course, not even sure why I put it there, brainfart. Quickfix: https://github.com/NixOS/nixpkgs/pull/83876
