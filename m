From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appres: 1.0.4 -> 1.0.5
Date: Sat, 24 Mar 2018 21:13:38 +0000
Message-ID: <37265.rc176920285@nixpkgs.nixlore.dev>
In-Reply-To: <37265.patch.2ad8d4cf6b3f@nixpkgs.nixlore.dev>
References: <37265@nixpkgs.nixlore.dev> <37265.patch.2ad8d4cf6b3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37265#discussion_r176920285
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
> @@ -140,10 +140,10 @@ let
>    }) // {inherit ;};
>  
>    encodings = (mkDerivation "encodings" {
> -    name = "encodings-1.0.4";

You should update your script to handle this case here..

It updated all 1.0.4 versions in this file to 1.0.5 versions, which may not exist and even if they did, the hash isn't changed, so it would probably still build..
