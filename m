From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [nixos-20.03] haskellPackages.hakyll-contrib-hyphenation: jailbreak
Date: Mon, 16 Mar 2020 03:48:51 +0000
Message-ID: <82703.rc392770620@nixpkgs.nixlore.dev>
In-Reply-To: <82703.patch.4a36d2d8623a@nixpkgs.nixlore.dev>
References: <82703@nixpkgs.nixlore.dev> <82703.patch.4a36d2d8623a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82703#discussion_r392770620
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -108352,7 +108352,6 @@ self: {
>         description = "automatic hyphenation for Hakyll";
>         license = stdenv.lib.licenses.mit;
>         hydraPlatforms = stdenv.lib.platforms.none;

You'll have to remove this line as well, otherwise hydra won't build this.

```suggestion
```
