From: "puckipedia" <puckipedia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frozen-bubble: install desktop file
Date: Tue, 05 May 2020 09:49:11 +0000
Message-ID: <86914.rc419989075@nixpkgs.nixlore.dev>
In-Reply-To: <86914.patch.e2dcfec02b6d@nixpkgs.nixlore.dev>
References: <86914@nixpkgs.nixlore.dev> <86914.patch.e2dcfec02b6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86914#discussion_r419989075
X-GitHub-Login: puckipedia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/frozen-bubble/default.nix b/pkgs/games/frozen-bubble/default.nix
> @@ -16,6 +16,27 @@ perlPackages.buildPerlModule {
>    propagatedBuildInputs = with perlPackages; [ AlienSDL CompressBzip2 FileShareDir FileWhich IPCSystemSimple LocaleMaketextLexicon ];
>  
>    perlPreHook = "export LD=$CC";
> +

Trailing whitespace (I think? Github doesn't show it, but my local git does.)
