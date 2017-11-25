From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: 1.21.0 -> 1.22.1
Date: Sat, 25 Nov 2017 09:03:53 +0000
Message-ID: <31982.rc153041504@nixpkgs.nixlore.dev>
In-Reply-To: <31982@nixpkgs.nixlore.dev>
References: <31982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31982#discussion_r153041504
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bokeh/default.nix b/pkgs/development/python-modules/bokeh/default.nix
> @@ -75,6 +75,7 @@ buildPythonPackage rec {
>    '';
>  
>    meta = {
> +    broken = true;

please remove this. As @orivej pointed out, it builds, and if it doesn't, it needs to be fixed outside this PR.
