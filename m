From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various window managers
Date: Wed, 13 May 2020 12:32:33 +0000
Message-ID: <87716.rc424399614@nixpkgs.nixlore.dev>
In-Reply-To: <87716.patch.43ce2a521991@nixpkgs.nixlore.dev>
References: <87716@nixpkgs.nixlore.dev> <87716.patch.43ce2a521991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87716#discussion_r424399614
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/berry.nix b/nixos/modules/services/x11/window-managers/berry.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +let
> +  cfg = config.services.xserver.windowManager.berry;
> +in
> +{
> +  ###### interface
> +  options = {
> +    services.xserver.windowManager.berry.enable = mkEnableOption "berry";

Maybe a more descriptive text for the option is a good idea.
