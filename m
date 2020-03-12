From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi 18.5 -> 18.6
Date: Thu, 12 Mar 2020 13:50:59 +0000
Message-ID: <82317.rc391633651@nixpkgs.nixlore.dev>
In-Reply-To: <82317.patch.b6b89f1f0a80@nixpkgs.nixlore.dev>
References: <82317@nixpkgs.nixlore.dev> <82317.patch.b6b89f1f0a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82317#discussion_r391633651
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/default.nix b/pkgs/applications/video/kodi/default.nix
> @@ -43,15 +43,15 @@ assert vdpauSupport -> libvdpau != null;
> [...]
>    rel = "Leia";
>  
>    kodi_src = fetchFromGitHub {
>      owner  = "xbmc";
>      repo   = "xbmc";
> -    rev    = "${kodiVersion}-${rel}";
> -    sha256 = "0pcrraj1ddzrd296br10yjnaxgb3iym74xzixcakaqhhp00f5hf6";
> +    rev    = "18.6-Leia";

do not dry evaluate the variables here
