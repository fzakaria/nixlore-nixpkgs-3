From: "Jerryx0709" <Jerryx0709@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vinegar: update kombucha to 20261213220021
Date: Tue, 15 Dec 2026 20:08:20 +0000
Message-ID: <602877.rc4936013843@nixpkgs.nixlore.dev>
In-Reply-To: <602877.rc4934325864@nixpkgs.nixlore.dev>
References: <602877@nixpkgs.nixlore.dev> <602877.rc4934325864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602877#discussion_r4936013843
X-GitHub-Login: Jerryx0709
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215200820.iWzXSqMqppOAUWfr_cH0rTJcuw_y0CUbyGDZfHokD-8@z>

> diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
> @@ -125,7 +127,6 @@ buildGoModule (finalAttrs: {
>    ];
>  
>    postPatch = ''
> -    substituteInPlace Makefile --replace-fail 'gtk-update-icon-cache' '${lib.getExe' gtk4 "gtk4-update-icon-cache"}'

We don't call `make host` anywhere from what I see
