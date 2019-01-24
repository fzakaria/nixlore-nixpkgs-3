From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dwm-status: add module
Date: Thu, 24 Jan 2019 14:42:28 +0000
Message-ID: <51319.rc250631798@nixpkgs.nixlore.dev>
In-Reply-To: <51319.rc250388604@nixpkgs.nixlore.dev>
References: <51319@nixpkgs.nixlore.dev> <51319.rc250388604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51319#discussion_r250631798
X-GitHub-Login: Gerschtli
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

Is there anywhere a definition for the difference between service and program?
