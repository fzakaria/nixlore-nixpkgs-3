From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.zeromq4-haskell_0_8_0: unbreak
Date: Fri, 12 Apr 2019 14:21:48 +0000
Message-ID: <59333.rc274927593@nixpkgs.nixlore.dev>
In-Reply-To: <59333.rc274841657@nixpkgs.nixlore.dev>
References: <59333@nixpkgs.nixlore.dev> <59333.rc274841657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59333#discussion_r274927593
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -250373,7 +250373,6 @@ self: {
>         description = "Bindings to ZeroMQ 4.x";
>         license = stdenv.lib.licenses.mit;
>         hydraPlatforms = stdenv.lib.platforms.none;
> -       broken = true;

Okay, what file should I be editing instead? The comment at the top of the file doesn't have this information.
