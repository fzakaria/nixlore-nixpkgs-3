From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhttpseverywhere: update git remote
Date: Sat, 29 Oct 2016 17:06:47 +0000
Message-ID: <19938.rc85644220@nixpkgs.nixlore.dev>
In-Reply-To: <19938.rc85639014@nixpkgs.nixlore.dev>
References: <19938@nixpkgs.nixlore.dev> <19938.rc85639014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19938#discussion_r85644220
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhttpseverywhere/default.nix b/pkgs/development/libraries/libhttpseverywhere/default.nix
> @@ -1,13 +1,12 @@
> [...]
>    version = "0.2.3";
>  
> -  src = fetchFromGitHub {
> -    owner = "grindhold";
> -    repo  = "libhttpseverywhere";
> -    rev = "${version}";
> +  src = fetchgit {
> +    url    = "https://git.gnome.org/browse/libhttpseverywhere";

I updated it to use GNOME mirrors.
