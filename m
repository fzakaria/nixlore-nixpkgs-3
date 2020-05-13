From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various window managers
Date: Wed, 13 May 2020 12:31:29 +0000
Message-ID: <87716.rc424398992@nixpkgs.nixlore.dev>
In-Reply-To: <87716.patch.6aeaa1019c5f@nixpkgs.nixlore.dev>
References: <87716@nixpkgs.nixlore.dev> <87716.patch.6aeaa1019c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87716#discussion_r424398992
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/yeahwm.nix b/nixos/modules/services/x11/window-managers/yeahwm.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +let
> +  cfg = config.services.xserver.windowManager.yeahwm;
> +in
> +{
> +  ###### interface
> +  options = {
> +    services.xserver.windowManager.yeahwm.enable = mkEnableOption "yeahwm";

Maybe a more descriptive text for the option is a good idea.
