From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] create_ap: init at 0.4.6
Date: Wed, 23 Jan 2019 21:17:46 +0000
Message-ID: <54000.rc250375538@nixpkgs.nixlore.dev>
In-Reply-To: <54000.patch.53a238770d9c@nixpkgs.nixlore.dev>
References: <54000@nixpkgs.nixlore.dev> <54000.patch.53a238770d9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54000#discussion_r250375538
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/create_ap.nix b/nixos/modules/services/networking/create_ap.nix
> @@ -0,0 +1,141 @@
> [...]
> +in {
> +
> +  ###### interface
> +  options.services.create_ap = {
> +    enable = mkEnableOption "Enable Create Access Point Service";
> +
> +    extraConfig = mkOption {
> +      description = "Extra config (see https://github.com/oblique/create_ap/blob/master/create_ap.conf).";

Use `<link xlink:href="https://..."/>` to get the link to be clickable in the docs
