From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dwm-status: add module
Date: Thu, 24 Jan 2019 19:01:31 +0000
Message-ID: <51319.rc250736701@nixpkgs.nixlore.dev>
In-Reply-To: <51319.rc250388604@nixpkgs.nixlore.dev>
References: <51319@nixpkgs.nixlore.dev> <51319.rc250388604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51319#discussion_r250736701
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dwm-status.nix b/nixos/modules/programs/dwm-status.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +{
> +
> +  ###### interface
> +
> +  options = {
> +
> +    programs.dwm-status = {

It's just that `services.*` is reserved for things that start systemd services, while `programs.*` is mostly for config files for programs when you run them yourself.
