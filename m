From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [nixos-20.03] haskellPackages.hakyll-contrib-hyphenation: jailbreak
Date: Mon, 16 Mar 2020 20:58:19 +0000
Message-ID: <82703.rc393306695@nixpkgs.nixlore.dev>
In-Reply-To: <82703.rc392770620@nixpkgs.nixlore.dev>
References: <82703@nixpkgs.nixlore.dev> <82703.rc392770620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82703#discussion_r393306695
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -108352,7 +108352,6 @@ self: {
>         description = "automatic hyphenation for Hakyll";
>         license = stdenv.lib.licenses.mit;
>         hydraPlatforms = stdenv.lib.platforms.none;

Done, thanks.
