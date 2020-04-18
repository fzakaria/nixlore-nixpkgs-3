From: "vrom911" <vrom911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] haskellPackages: unbreak typerep-map, co-log and co-log-sys
Date: Sat, 18 Apr 2020 19:07:40 +0000
Message-ID: <85486.rc410738007@nixpkgs.nixlore.dev>
In-Reply-To: <85486@nixpkgs.nixlore.dev>
References: <85486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85486#discussion_r410738007
X-GitHub-Login: vrom911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1507,6 +1507,14 @@ self: super: {
>    # Fixed at head, but hasn't cut a release in awhile.
>    darcs = doJailbreak super.darcs;
>  
> +  # Test suite's dependencies (QuickCheck etc.) are outdated
> +  # see https://github.com/kowainik/typerep-map/issues/81

This issue was resolved. New [`typerep-map-0.3.3.0`](https://hackage.haskell.org/package/typerep-map-0.3.3.0) has been released on Hackage.
