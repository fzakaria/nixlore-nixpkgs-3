From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Eduvpn client: init at 1.0.1
Date: Fri, 02 Mar 2018 22:52:16 +0000
Message-ID: <36122.rc171983751@nixpkgs.nixlore.dev>
In-Reply-To: <36122.rc171956880@nixpkgs.nixlore.dev>
References: <36122@nixpkgs.nixlore.dev> <36122.rc171956880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36122#discussion_r171983751
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -997,6 +997,8 @@ with pkgs;
>  
>    edac-utils = callPackage ../os-specific/linux/edac-utils { };
>  
> +  eduvpn-client = callPackage ../applications/networking/python-eduvpn-client { };

It may have that, but essentially it is really an application people can use to get a VPN account. The API is minimal.
