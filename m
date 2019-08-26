From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiv2: 0.27.1 -> 0.27.2
Date: Mon, 26 Aug 2019 10:01:27 +0000
Message-ID: <67453.rc317536960@nixpkgs.nixlore.dev>
In-Reply-To: <67453.rc317526833@nixpkgs.nixlore.dev>
References: <67453@nixpkgs.nixlore.dev> <67453.rc317526833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67453#discussion_r317536960
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/exiv2/default.nix b/pkgs/development/libraries/exiv2/default.nix
> @@ -58,8 +53,6 @@ stdenv.mkDerivation rec {
>      "doc"
>    ];
>  
> -  doCheck = stdenv.isLinux;

Oh :(
