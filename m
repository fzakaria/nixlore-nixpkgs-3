From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: pre6631_e58a7144 -> pre6631_324a5dc9
Date: Thu, 27 Jun 2019 09:53:35 +0000
Message-ID: <63849.rc298096866@nixpkgs.nixlore.dev>
In-Reply-To: <63849.patch.6eee55559730@nixpkgs.nixlore.dev>
References: <63849@nixpkgs.nixlore.dev> <63849.patch.6eee55559730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63849#discussion_r298096866
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -181,12 +181,12 @@ in rec {
>  
>    nixUnstable = lib.lowPrio (callPackage common rec {
>      name = "nix-2.3${suffix}";
> -    suffix = "pre6631_e58a7144";
> +    suffix = "pre6631_324a5dc9";

This should be `pre6779_324a5dc9`.
