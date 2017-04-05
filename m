From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/fontconfig/ultimate: preset remove warning
Date: Wed, 05 Apr 2017 17:03:38 +0000
Message-ID: <24635.rc109972177@nixpkgs.nixlore.dev>
In-Reply-To: <24635.patch.fe18ddd80231@nixpkgs.nixlore.dev>
References: <24635@nixpkgs.nixlore.dev> <24635.patch.fe18ddd80231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24635#discussion_r109972177
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -204,5 +204,6 @@ with lib;
>        "Set the option `services.xserver.displayManager.sddm.package' instead.")
>      (mkRemovedOptionModule [ "fonts" "fontconfig" "forceAutohint" ] "")
>      (mkRemovedOptionModule [ "fonts" "fontconfig" "renderMonoTTFAsBitmap" ] "")
> +    (mkRemovedOptionModule [ "fonts" "fontconfig" "ultimate" "preset" ] "See nixpkgs commit 65592837b6e62fb555d6e8c891f347428886c4f2");

The semicolon here seems wrong. (Highligting :tada:)
