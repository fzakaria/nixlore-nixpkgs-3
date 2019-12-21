From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handbrake: 1.2.2 -> 1.3.0
Date: Sat, 21 Dec 2019 01:04:54 +0000
Message-ID: <76112.rc360618437@nixpkgs.nixlore.dev>
In-Reply-To: <76112.rc360610014@nixpkgs.nixlore.dev>
References: <76112@nixpkgs.nixlore.dev> <76112.rc360610014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76112#discussion_r360618437
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -118,6 +116,12 @@ stdenv.mkDerivation rec {
>      cd build
>    '';
>  
> +  dontUseNinjaBuild = true;

I didn't want to aggravate a potentially heated situation with upstream as described in the nixpkgs issue. I'll try another approach to see if you prefer it.
