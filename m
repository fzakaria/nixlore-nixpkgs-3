From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] update most packages I maintain
Date: Sun, 03 Nov 2019 07:57:39 +0000
Message-ID: <72020.rc341839684@nixpkgs.nixlore.dev>
In-Reply-To: <72020.rc341784695@nixpkgs.nixlore.dev>
References: <72020@nixpkgs.nixlore.dev> <72020.rc341784695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72020#discussion_r341839684
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quakespasm/vulkan.nix b/pkgs/games/quakespasm/vulkan.nix
> @@ -2,14 +2,14 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "vkquake";
> -  majorVersion = "1.01";
> -  version = "${majorVersion}.0";
> +  majorVersion = "1.02";
> +  version = "${majorVersion}.1";

@jonringer Done. This was a copy-paste from `pkgs/games/quakespasm/default.nix`
