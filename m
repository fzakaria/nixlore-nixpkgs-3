From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iio: explain why you might want IIO sensor support.
Date: Wed, 01 Apr 2020 15:31:12 +0000
Message-ID: <82629.rc401706774@nixpkgs.nixlore.dev>
In-Reply-To: <82629.patch.ac20f0fc596a@nixpkgs.nixlore.dev>
References: <82629@nixpkgs.nixlore.dev> <82629.patch.ac20f0fc596a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82629#discussion_r401706774
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/sensor/iio.nix b/nixos/modules/hardware/sensor/iio.nix
> @@ -8,7 +8,11 @@ with lib;
> [...]
>      hardware.sensor.iio = {
>        enable = mkOption {
> -        description = "Enable this option to support IIO sensors.";
> +        description = ''
> +          Enable this option to support IIO sensors.
> +
> +          IIO sensors are used for orientation and ambient light
> +          sensors on some mobile devices.'';

```suggestion
          sensors on some mobile devices.
        '';
```
