From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fdtools: init at 2020.05.04
Date: Wed, 20 May 2020 09:51:38 +0000
Message-ID: <88014.c631370613@nixpkgs.nixlore.dev>
In-Reply-To: <88014@nixpkgs.nixlore.dev>
References: <88014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88014#issuecomment-631370613
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed

On Tue, May 19, 2020 at 8:46 PM Maximilian Bosch <notifications@github.com>
wrote:

> *@Ma27* commented on this pull request.
> ------------------------------
>
> In pkgs/tools/misc/fdtools/default.nix
> <https://github.com/NixOS/nixpkgs/pull/88014#discussion_r427523178>:
>
> > @@ -0,0 +1,78 @@
> +{ stdenv, lib, fetchurl, skawarePackages }:
> +
> +let
> +  pname = "fdtools";
> +  version = "2020.05.04";
> +  sha256 = "0lnafcp4yipi0dl8gh33zjs8wlpz0mim8mwmiz9s49id0b0fmlla";
> +
> +in stdenv.mkDerivation {
> +  inherit pname version;
> +
> +  src = fetchurl {
> +    url = "https://code.dogmap.org/pname/releases/fdtools-${version}.tar.bz2";
>
> should be ${pname}, right?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/88014#pullrequestreview-414728044>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAYB5ZS2MA5STIJXUHDK7SLRSLHYNANCNFSM4NDKASVQ>
> .
>
