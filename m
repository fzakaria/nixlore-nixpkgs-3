From: "KamaleiZestri" <KamaleiZestri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shoko: Specify service user
Date: Sat, 02 Jan 2027 07:17:28 +0000
Message-ID: <610358.rc5121261851@nixpkgs.nixlore.dev>
In-Reply-To: <610358.rc5119590253@nixpkgs.nixlore.dev>
References: <610358@nixpkgs.nixlore.dev> <610358.rc5119590253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610358#discussion_r5121261851
X-GitHub-Login: KamaleiZestri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/shoko.nix b/nixos/modules/services/misc/shoko.nix
> @@ -80,7 +85,7 @@ in
>        serviceConfig = {
>          Type = "simple";
>  
> -        DynamicUser = true;
> +        User = cfg.user;

Copying Jellyfin's implementation sounds good to me. It is now done.
