From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: fix redirected urls (again)
Date: Wed, 25 Mar 2020 20:16:24 +0000
Message-ID: <82993.rc398141113@nixpkgs.nixlore.dev>
In-Reply-To: <82993.patch.5b49816cf4d1@nixpkgs.nixlore.dev>
References: <82993@nixpkgs.nixlore.dev> <82993.patch.5b49816cf4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82993#discussion_r398141113
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gqrx/default.nix b/pkgs/applications/radio/gqrx/default.nix
> @@ -38,7 +38,7 @@ mkDerivation rec {
>        including Funcube Dongle Pro/Pro+, rtl-sdr, HackRF, and Universal
>        Software Radio Peripheral (USRP) devices.
>      '';
> -    homepage = http://gqrx.dk/;
> +    homepage = https://gqrx.dk/;

```suggestion
    homepage = "https://gqrx.dk/";
```
