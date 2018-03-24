From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appres: 1.0.4 -> 1.0.5
Date: Sat, 24 Mar 2018 21:16:03 +0000
Message-ID: <37265.rc176920346@nixpkgs.nixlore.dev>
In-Reply-To: <37265.rc176920285@nixpkgs.nixlore.dev>
References: <37265@nixpkgs.nixlore.dev> <37265.rc176920285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37265#discussion_r176920346
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
> @@ -140,10 +140,10 @@ let
>    }) // {inherit ;};
>  
>    encodings = (mkDerivation "encodings" {
> -    name = "encodings-1.0.4";

Yes. I fixed this issue recently by making it give up when a file has multiple fetchers in it. That will have to do until I figured out how to make it smarter.
