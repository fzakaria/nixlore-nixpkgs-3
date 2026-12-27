From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-glib-translator: 25.04 -> 26.11.1
Date: Sun, 27 Dec 2026 11:27:59 +0000
Message-ID: <607585.rc5066004492@nixpkgs.nixlore.dev>
In-Reply-To: <607585.patch.a262b9087a07@nixpkgs.nixlore.dev>
References: <607585@nixpkgs.nixlore.dev> <607585.patch.a262b9087a07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607585#discussion_r5066004492
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/appmenu-glib-translator/package.nix b/pkgs/by-name/ap/appmenu-glib-translator/package.nix
> @@ -11,13 +11,13 @@
> [...]
> +  version = "26.11.1";
>  
>    src = fetchFromGitLab {
>      owner = "vala-panel-project";
>      repo = "vala-panel-appmenu";
>      tag = finalAttrs.version;
> -    hash = "sha256-v5J3nwViNiSKRPdJr+lhNUdKaPG82fShPDlnmix5tlY=";
> +    hash = "sha256-MdWog0c+XeZPtFY9Y1jJ4/TDWLApj7RQ9yjYv5fNImU=";

Can you also add an `updateScript` please?
