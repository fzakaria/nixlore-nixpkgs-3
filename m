From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard service: allow empty interfaces
Date: Sat, 25 May 2019 08:21:49 +0000
Message-ID: <61743.rc287555558@nixpkgs.nixlore.dev>
In-Reply-To: <61743.rc286389378@nixpkgs.nixlore.dev>
References: <61743@nixpkgs.nixlore.dev> <61743.rc286389378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61743#discussion_r287555558
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -301,8 +301,10 @@ in
>  
>      networking.wireguard = {
>  
> +      enable = mkEnableOption "WireGuard";

Good idea, done!
