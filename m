From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: add ardour 6 and make it the default
Date: Wed, 27 May 2020 09:49:45 +0000
Message-ID: <88950.rc430995128@nixpkgs.nixlore.dev>
In-Reply-To: <88950.patch.973b838178d4@nixpkgs.nixlore.dev>
References: <88950@nixpkgs.nixlore.dev> <88950.patch.973b838178d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88950#discussion_r430995128
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
> @@ -5,74 +5,79 @@
> [...]
> -    wafHook
> -    makeWrapper
> -    pkg-config
> -    itstool
>      doxygen
>      graphviz # for dot
> +    itstool
> +    makeWrapper

`makeWrapper` is not used, please remove
