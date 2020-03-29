From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etesync-dav: init module
Date: Sun, 29 Mar 2020 11:35:33 +0000
Message-ID: <83479.rc399784684@nixpkgs.nixlore.dev>
In-Reply-To: <83479.rc399655756@nixpkgs.nixlore.dev>
References: <83479@nixpkgs.nixlore.dev> <83479.rc399655756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83479#discussion_r399784684
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/etesync-dav.nix b/nixos/modules/services/misc/etesync-dav.nix
> @@ -0,0 +1,69 @@
> [...]
> +let
> +  cfg = config.services.etesync-dav;
> +in
> +  {
> +    options.services.etesync-dav = {
> +      enable = mkEnableOption "etesync-dav";
> +
> +      package = mkOption {

 I've been adding it to all modules I contribute because I figured it was a best practice. But good point, I will remove it.
