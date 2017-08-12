From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dns-root-data: 2017-07-11 -> 2017-07-26
Date: Sat, 12 Aug 2017 06:56:19 +0000
Message-ID: <28178.rc132811236@nixpkgs.nixlore.dev>
In-Reply-To: <28178.patch.363ccd18deab@nixpkgs.nixlore.dev>
References: <28178@nixpkgs.nixlore.dev> <28178.patch.363ccd18deab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28178#discussion_r132811236
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/dns-root-data/default.nix b/pkgs/data/misc/dns-root-data/default.nix
> @@ -4,7 +4,7 @@ let
>  
>    rootHints = fetchurl {
>      url = "http://www.internic.net/domain/named.root";

Probably something like that would be preferable in the future: https://github.com/Mic92/iana-etc
