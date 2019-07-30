From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpd: nixos module support for standard users
Date: Tue, 30 Jul 2019 14:47:11 +0000
Message-ID: <62771.rc308766144@nixpkgs.nixlore.dev>
In-Reply-To: <62771.rc308157526@nixpkgs.nixlore.dev>
References: <62771@nixpkgs.nixlore.dev> <62771.rc308157526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62771#discussion_r308766144
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -136,67 +144,73 @@ in {
>            parameter is omitted from the configuration.
>          '';
>        };
> +
> +      addBinariesToGlobalEnvironment = mkOption {

I also don't think we need to have this option.
