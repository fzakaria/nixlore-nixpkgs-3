From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add versions to packages missing it
Date: Fri, 25 May 2018 10:06:21 +0000
Message-ID: <41009.rc190848807@nixpkgs.nixlore.dev>
In-Reply-To: <41009.rc190489125@nixpkgs.nixlore.dev>
References: <41009@nixpkgs.nixlore.dev> <41009.rc190489125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41009#discussion_r190848807
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/mist.nix b/pkgs/applications/altcoins/mist.nix
> @@ -56,7 +56,7 @@ let
>    };
>  in
>  buildFHSUserEnv {
> -  name = "mist";
> +  inherit name;

I thought maybe about giving unwrapped version a suffix, like `-unwrapped`.
