From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm-enso-os-greeter: init at 0.2.1
Date: Tue, 14 Aug 2018 15:07:25 +0000
Message-ID: <44920.rc209988822@nixpkgs.nixlore.dev>
In-Reply-To: <44920.rc209441771@nixpkgs.nixlore.dev>
References: <44920@nixpkgs.nixlore.dev> <44920.rc209441771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44920#discussion_r209988822
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
> @@ -71,8 +71,9 @@ in
>    # here determines the default: later modules (if enable) are
>    # preferred.
>    imports = [
> -    ./lightdm-greeters/gtk.nix
> +    ./lightdm-greeters/enso-os.nix
>      ./lightdm-greeters/mini.nix
> +    ./lightdm-greeters/gtk.nix

With #44926, it doesn't seem to be a problem, so I'll just remove the reordering.
