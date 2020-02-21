From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nix-store-gcs-proxy service
Date: Fri, 21 Feb 2020 13:59:57 +0000
Message-ID: <79925.c589664348@nixpkgs.nixlore.dev>
In-Reply-To: <79925@nixpkgs.nixlore.dev>
References: <79925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79925#issuecomment-589664348
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 03:00 21.02.20, Mark Karpov wrote:
> mrkkrp commented on this pull request.
> 
> 
> 
> > @@ -0,0 +1,74 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +let
> +  opts = { name, config, ... }: {
> +    options = {
> +      enable = mkOption {
> 
> AFAIU `mkEnableOption` sets `false` as the default, whereas here we want it to be `true`.

That is indeed true. Sorry for the noise then :)
