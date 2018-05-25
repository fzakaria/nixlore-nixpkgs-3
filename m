From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add versions to packages missing it
Date: Fri, 25 May 2018 10:25:43 +0000
Message-ID: <41009.rc190852981@nixpkgs.nixlore.dev>
In-Reply-To: <41009.patch.02297beade78@nixpkgs.nixlore.dev>
References: <41009@nixpkgs.nixlore.dev> <41009.patch.02297beade78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41009#discussion_r190852981
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/estudio/default.nix b/pkgs/misc/cups/drivers/estudio/default.nix
> @@ -11,10 +11,6 @@ stdenv.mkDerivation {
>  
>    buildInputs = [ perl ];
>  
> -  phases = [ "unpackPhase"

This `phases = ...` change should probably be split out of this PR.
