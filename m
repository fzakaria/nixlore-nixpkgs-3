From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pixiecore: init
Date: Thu, 26 Mar 2020 16:49:12 +0000
Message-ID: <83406.rc398728079@nixpkgs.nixlore.dev>
In-Reply-To: <83406.r382205399@nixpkgs.nixlore.dev>
References: <83406@nixpkgs.nixlore.dev> <83406.r382205399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83406#discussion_r398728079
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -346,6 +346,7 @@ in
>        zoneminder = 314;
>        paperless = 315;
>        #mailman = 316;  # removed 2019-08-30
> +      pixiecore = 317;

I don't think we need a statically allocated uid/gid here.
The service itself has no state to maintain.

```suggestion
```
