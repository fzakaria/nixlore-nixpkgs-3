From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starship: 0.36.0 -> 0.36.1
Date: Thu, 20 Feb 2020 02:58:21 +0000
Message-ID: <80591.rc381695872@nixpkgs.nixlore.dev>
In-Reply-To: <80591.rc381678442@nixpkgs.nixlore.dev>
References: <80591@nixpkgs.nixlore.dev> <80591.rc381678442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80591#discussion_r381695872
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/starship/default.nix b/pkgs/tools/misc/starship/default.nix
> @@ -22,7 +22,7 @@ rustPlatform.buildRustPackage rec {
>    # Delete this on next update; see #79975 for details
>    legacyCargoFetcher = true;

done
