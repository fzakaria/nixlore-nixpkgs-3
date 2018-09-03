From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Various build fixes
Date: Mon, 03 Sep 2018 16:55:58 +0000
Message-ID: <45967.rc214735729@nixpkgs.nixlore.dev>
In-Reply-To: <45967.rc214595836@nixpkgs.nixlore.dev>
References: <45967@nixpkgs.nixlore.dev> <45967.rc214595836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45967#discussion_r214735729
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/amule/default.nix b/pkgs/tools/networking/p2p/amule/default.nix
> @@ -22,6 +22,8 @@ mkDerivation rec {
>      ++ lib.optional httpServer libpng
>      ++ lib.optional client libX11;
>  
> +  patches = [ ./upnp-1.8.patch ];

Someone actually dropped it as an attachment in the upstream issue. 
That's not reliable place to fetch from obviously :stuck_out_tongue_winking_eye:
