From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: Add vulkan support
Date: Sat, 19 Jan 2019 00:54:53 +0000
Message-ID: <54290.rc249225024@nixpkgs.nixlore.dev>
In-Reply-To: <54290.rc249224765@nixpkgs.nixlore.dev>
References: <54290@nixpkgs.nixlore.dev> <54290.rc249224765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54290#discussion_r249225024
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -19,6 +19,11 @@
>    , libcdio          ? null
>    , libcdio-paranoia ? null
>  
> +, vulkanSupport ? true

I was not aware this was gonna break the darwin build. Fixed :)
