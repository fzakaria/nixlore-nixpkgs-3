From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/public-inbox: init
Date: Mon, 13 Jan 2020 07:20:32 +0000
Message-ID: <77450.rc365667432@nixpkgs.nixlore.dev>
In-Reply-To: <77450.rc365600786@nixpkgs.nixlore.dev>
References: <77450@nixpkgs.nixlore.dev> <77450.rc365600786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77450#discussion_r365667432
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
> @@ -0,0 +1,431 @@
> [...]
> +                    cfg.watch.spamCheck == "spamc";
> +
> +in
> +
> +{
> +  options = {
> +    services.public-inbox = {
> +      enable = mkEnableOption "the public-inbox mail archiver";

In my duck-duck-go search it is in 4th place. Google place it in 1st, and with a better title and text snippet. I think at least for duck-duck-go users it would help to make it obvious what this module is talking about.
