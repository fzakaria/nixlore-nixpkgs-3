From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installer: autorun xserver in graphical media
Date: Sun, 29 Sep 2019 00:12:38 +0000
Message-ID: <46997.rc329331865@nixpkgs.nixlore.dev>
In-Reply-To: <46997.patch.489548310fa1@nixpkgs.nixlore.dev>
References: <46997@nixpkgs.nixlore.dev> <46997.patch.489548310fa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46997#discussion_r329331865
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -284,6 +284,14 @@ let
>          ${buildMenuAdditionalParamsGrub2 config "video=1920x1080@60"}
>        }
>  
> +      # If we boot into a graphical environment where X is autorunned

(it's not an issue per se) should it be autoran? or rephrased? English is weird, even weirderer when neologisms are introduced! ;)
