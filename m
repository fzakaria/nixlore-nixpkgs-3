From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi 18.5 -> 18.6
Date: Fri, 13 Mar 2020 09:40:03 +0000
Message-ID: <82317.rc392121015@nixpkgs.nixlore.dev>
In-Reply-To: <82317.rc391633651@nixpkgs.nixlore.dev>
References: <82317@nixpkgs.nixlore.dev> <82317.rc391633651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82317#discussion_r392121015
X-GitHub-Login: dasj19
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

sorry for all the force pushing.... I redid the change all over to get rid of the old commits. Hope it is fine now... (no experience with squashing)
