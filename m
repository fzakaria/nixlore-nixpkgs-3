From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Minimal: 3.7.4 -> 3.7.5
Date: Mon, 02 Dec 2019 19:12:52 +0000
Message-ID: <73824.rc352777224@nixpkgs.nixlore.dev>
In-Reply-To: <73824.rc352369571@nixpkgs.nixlore.dev>
References: <73824@nixpkgs.nixlore.dev> <73824.rc352369571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73824#discussion_r352777224
X-GitHub-Login: FRidh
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

removed rec in 92d2153e6c54439fdc3e822a10c54a1b47fd32f4. If overriding is broken, show it with an example.
