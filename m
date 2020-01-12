From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/public-inbox: init
Date: Sun, 12 Jan 2020 18:12:39 +0000
Message-ID: <77450.rc365600786@nixpkgs.nixlore.dev>
In-Reply-To: <77450.patch.c9be0a397034@nixpkgs.nixlore.dev>
References: <77450@nixpkgs.nixlore.dev> <77450.patch.c9be0a397034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77450#discussion_r365600786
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

Can you add some more info, perhaps upstream URL? The name "public-inbox" is not search friendly, I don't know what this is 😊
