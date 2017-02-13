From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: fix on i686
Date: Mon, 13 Feb 2017 01:12:20 +0000
Message-ID: <22717.rc100711526@nixpkgs.nixlore.dev>
In-Reply-To: <22717.rc100709848@nixpkgs.nixlore.dev>
References: <22717@nixpkgs.nixlore.dev> <22717.rc100709848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22717#discussion_r100711526
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
> @@ -39,6 +39,8 @@ in stdenv.mkDerivation rec {
>      sha256 = "0a4psqsf71vc6hfgyv55jclsx8yb7lf4w840qlq6cq8j3hsjaavi";
>    };
>  
> +  patches = [ ./i386.patch ];

Merged because the patch will fail to apply saying it was already applied.
