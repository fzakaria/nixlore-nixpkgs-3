From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libappindicator-gtk2: add missing automake step
Date: Sat, 30 Nov 2019 14:27:09 +0000
Message-ID: <74733.rc352287835@nixpkgs.nixlore.dev>
In-Reply-To: <74733.patch.573ab436a4e8@nixpkgs.nixlore.dev>
References: <74733@nixpkgs.nixlore.dev> <74733.patch.573ab436a4e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74733#discussion_r352287835
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libappindicator/default.nix b/pkgs/development/libraries/libappindicator/default.nix
> @@ -47,7 +47,6 @@ stdenv.mkDerivation rec {
>    ];
>  
>    postPatch = ''

Is the rest of `postPatch` necessary with `autoreconfHook`?
