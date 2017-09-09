From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Slic3r: 1.2.9 -> 1.3.0-dev
Date: Sat, 09 Sep 2017 08:28:50 +0000
Message-ID: <28958.rc137921713@nixpkgs.nixlore.dev>
In-Reply-To: <28958.rc137631787@nixpkgs.nixlore.dev>
References: <28958@nixpkgs.nixlore.dev> <28958.rc137631787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28958#discussion_r137921713
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -11946,6 +11946,7 @@ let self = _self // overrides; _self = with self; {
>        description = "Networking constants and support functions";
>        license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
>      };
> +    doCheck = false;

Nixpkgs doesn't have any "builtin" to do that. You have to fix it yourself.
