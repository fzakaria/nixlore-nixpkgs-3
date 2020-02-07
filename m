From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.perhaps: jailbreak
Date: Fri, 07 Feb 2020 13:01:31 +0000
Message-ID: <79330.rc376377981@nixpkgs.nixlore.dev>
In-Reply-To: <79330.patch.66c375741ae2@nixpkgs.nixlore.dev>
References: <79330@nixpkgs.nixlore.dev> <79330.patch.66c375741ae2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79330#discussion_r376377981
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1389,4 +1389,7 @@ self: super: {
>    # prettyprinter-1.6.0 fails its doctest suite.
>    prettyprinter_1_6_0 = dontCheck super.prettyprinter_1_6_0;
>  
> +  # the test suite has an overly tight restriction on doctest

Could you please add a link here to that upstream PR or issue you filed?
