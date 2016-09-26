From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: use service files from upstream when possible
Date: Mon, 26 Sep 2016 10:00:30 +0000
Message-ID: <18973.rc80443155@nixpkgs.nixlore.dev>
In-Reply-To: <18973.rc80442568@nixpkgs.nixlore.dev>
References: <18973@nixpkgs.nixlore.dev> <18973.rc80442568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18973#discussion_r80443155
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -117,6 +115,14 @@ in
>  
>    config = mkIf cfg.enable {
>  
> +    networking.firewall = {

Fair point, I'll make it configurable instead.
