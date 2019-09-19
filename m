From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Touchups for nixos/xfce4-14 for 19.09
Date: Thu, 19 Sep 2019 14:31:58 +0000
Message-ID: <68983.rc326208234@nixpkgs.nixlore.dev>
In-Reply-To: <68983.patch.a8167d10f6d3@nixpkgs.nixlore.dev>
References: <68983@nixpkgs.nixlore.dev> <68983.patch.a8167d10f6d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68983#discussion_r326208234
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22704,7 +22704,6 @@ in
>    solarc-gtk-theme = callPackage ../misc/themes/solarc { };
>  
>    xfce = xfce4-12;

Yeah, but I plan to do that for 20.03 and I'd like to backport this PR.
