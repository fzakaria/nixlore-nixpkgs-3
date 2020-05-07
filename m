From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.7.92 -> 1.8.90
Date: Thu, 07 May 2020 08:25:34 +0000
Message-ID: <87162.rc421327929@nixpkgs.nixlore.dev>
In-Reply-To: <87162.patch.3c54bc07299f@nixpkgs.nixlore.dev>
References: <87162@nixpkgs.nixlore.dev> <87162.patch.3c54bc07299f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87162#discussion_r421327929
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
> @@ -29,6 +30,7 @@
>  , libXrender
>  , libXScrnSaver
>  , libXtst
> +, mesa_drivers

That should make OfBorg happy without affecting the actual derivation (assuming that's required) (1/2)
```suggestion
, mesa
```
