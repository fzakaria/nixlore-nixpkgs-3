From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweethome3d: 6.0 -> 6.1.2
Date: Sat, 23 Mar 2019 01:11:07 +0000
Message-ID: <58061.rc268375392@nixpkgs.nixlore.dev>
In-Reply-To: <58061.patch.65af64a29e34@nixpkgs.nixlore.dev>
References: <58061@nixpkgs.nixlore.dev> <58061.patch.65af64a29e34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58061#discussion_r268375392
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sweethome3d/default.nix b/pkgs/applications/misc/sweethome3d/default.nix
> @@ -47,6 +47,7 @@ let
>  
>      installPhase = ''
>        mkdir -p $out/bin
> +      ls -lR install/

Leftover from debugging? Meant to be removed?
