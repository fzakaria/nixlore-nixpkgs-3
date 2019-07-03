From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] plemora: init at 1.0.0
Date: Wed, 03 Jul 2019 16:42:04 +0000
Message-ID: <63930.rc300057200@nixpkgs.nixlore.dev>
In-Reply-To: <63930.patch.a6d1add10658@nixpkgs.nixlore.dev>
References: <63930@nixpkgs.nixlore.dev> <63930.patch.a6d1add10658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63930#discussion_r300057200
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1772,6 +1772,10 @@ in
>  
>    playerctl = callPackage ../tools/audio/playerctl { };
>  
> +  plemora = callPackage ../servers/web-apps/plemora {

s/plemora/pleroma/

Also in the package name and commit msg
