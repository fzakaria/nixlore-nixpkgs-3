From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] t3code: split into t3code-cli and t3code-desktop
Date: Sun, 27 Dec 2026 22:51:33 +0000
Message-ID: <605884.rc5068899899@nixpkgs.nixlore.dev>
In-Reply-To: <605884.rc5021136757@nixpkgs.nixlore.dev>
References: <605884@nixpkgs.nixlore.dev> <605884.rc5021136757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605884#discussion_r5068899899
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code-cli/package.nix b/pkgs/by-name/t3/t3code-cli/package.nix
> @@ -100,7 +100,7 @@ let
>  
>  in
>  symlinkJoin (finalAttrs: {
> -  pname = "t3code";
> +  pname = "t3code-cli";

I meant playwright in nixpkgs compared to Chromium, but I gave it a second look and it's not that far behind, so I think it's worth it. done

thx
