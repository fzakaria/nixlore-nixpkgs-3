From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various window managers
Date: Wed, 13 May 2020 12:30:10 +0000
Message-ID: <87716.rc424398222@nixpkgs.nixlore.dev>
In-Reply-To: <87716.patch.58a93ee62d9c@nixpkgs.nixlore.dev>
References: <87716@nixpkgs.nixlore.dev> <87716.patch.58a93ee62d9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87716#discussion_r424398222
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/smallwm.nix b/nixos/modules/services/x11/window-managers/smallwm.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +let
> +  cfg = config.services.xserver.windowManager.smallwm;
> +in
> +{
> +  ###### interface
> +  options = {
> +    services.xserver.windowManager.smallwm.enable = mkEnableOption "smallwm";

Maybe a more descriptive text for the option is a good idea.
