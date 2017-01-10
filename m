From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Anki: Darwin support
Date: Tue, 10 Jan 2017 02:22:57 +0000
Message-ID: <21681.rc95289769@nixpkgs.nixlore.dev>
In-Reply-To: <21681.rc94827386@nixpkgs.nixlore.dev>
References: <21681@nixpkgs.nixlore.dev> <21681.rc94827386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21681#discussion_r95289769
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
> @@ -41,7 +43,8 @@ stdenv.mkDerivation rec {
>      sha256 = "11j682g2mn723sz3bh4i44ggq29z053zcggy0glzn63zh9mxdly3";
>    };
>  
> -  patches = [ ./caps-fix.patch ];
> +  patches = [ ./caps-fix.patch ]

I think he was referring to the below one.
