From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Minimal: 3.7.4 -> 3.7.5
Date: Mon, 02 Dec 2019 22:18:40 +0000
Message-ID: <73824.rc352889062@nixpkgs.nixlore.dev>
In-Reply-To: <73824.rc352369571@nixpkgs.nixlore.dev>
References: <73824@nixpkgs.nixlore.dev> <73824.rc352369571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73824#discussion_r352889062
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -46,7 +46,7 @@ with pkgs;
>          inherit hasDistutilsCxxPatch pythonForBuild;
>    };
>  
> -in {
> +in rec {

Thanks, that fixes it.
