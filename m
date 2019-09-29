From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installer: autorun xserver in graphical media
Date: Sun, 29 Sep 2019 01:17:33 +0000
Message-ID: <46997.rc329333117@nixpkgs.nixlore.dev>
In-Reply-To: <46997.rc329331865@nixpkgs.nixlore.dev>
References: <46997@nixpkgs.nixlore.dev> <46997.rc329331865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46997#discussion_r329333117
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -284,6 +284,14 @@ let
>          ${buildMenuAdditionalParamsGrub2 config "video=1920x1080@60"}
>        }
>  
> +      # If we boot into a graphical environment where X is autorunned

I believe it's autoran, but it appears I've used multiple alternates even in the commit messages :smile: .
