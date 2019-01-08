From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/earlyoom: add notificationsCommand option
Date: Tue, 08 Jan 2019 04:25:54 +0000
Message-ID: <53444.rc245874351@nixpkgs.nixlore.dev>
In-Reply-To: <53444.rc245870144@nixpkgs.nixlore.dev>
References: <53444@nixpkgs.nixlore.dev> <53444.rc245870144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53444#discussion_r245874351
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
> @@ -63,6 +63,15 @@ in
>            Enable debugging messages.
>          '';
>        };
> +
> +      notificationsCommand = mkOption {
> +        type = types.string;
> +        default = null;

I've added example from earlyoom's readme. I didn't want to add it because it's fairly convoluted.
