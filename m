From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Passopolis password manager service
Date: Mon, 22 May 2017 17:05:22 +0000
Message-ID: <25907.rc117796841@nixpkgs.nixlore.dev>
In-Reply-To: <25907.patch.f487bf295900@nixpkgs.nixlore.dev>
References: <25907@nixpkgs.nixlore.dev> <25907.patch.f487bf295900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25907#discussion_r117796841
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/passopolis.nix b/nixos/modules/services/misc/passopolis.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  ###### interface
> +
> +  options = {
> +
> +    services.passopolis = {
> +
> +      enable = mkOption {

Please use `mkEnableOption`
