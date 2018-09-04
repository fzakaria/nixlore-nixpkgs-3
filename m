From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-sharp-2_0: fix build
Date: Tue, 04 Sep 2018 20:57:26 +0000
Message-ID: <46060.rc215064554@nixpkgs.nixlore.dev>
In-Reply-To: <46060.patch.d05689052c63@nixpkgs.nixlore.dev>
References: <46060@nixpkgs.nixlore.dev> <46060.patch.d05689052c63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46060#discussion_r215064554
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus-sharp/default.nix b/pkgs/development/libraries/dbus-sharp/default.nix
> @@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ pkgconfig autoreconfHook ];
> -  buildInputs = [ mono ];
> +  buildInputs = [ mono48 ];

Please add a comment linking to the upstream issue.
