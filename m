From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/fancontrol: init
Date: Wed, 25 Sep 2019 15:23:34 +0000
Message-ID: <69398.rc328188241@nixpkgs.nixlore.dev>
In-Reply-To: <69398.patch.6765f049f2ab@nixpkgs.nixlore.dev>
References: <69398@nixpkgs.nixlore.dev> <69398.patch.6765f049f2ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69398#discussion_r328188241
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fancontrol.nix b/nixos/modules/services/hardware/fancontrol.nix
> @@ -0,0 +1,46 @@
> [...]
> +        MINTEMP=hwmon0/pwm2=25
> +        MAXTEMP=hwmon0/pwm2=60
> +        MINSTART=hwmon0/pwm2=25
> +        MINSTOP=hwmon0/pwm2=10
> +        MINPWM=hwmon0/pwm2=0
> +        MAXPWM=hwmon0/pwm2=255
> +      '';
> +      description = "Configuration likely generated with pwmconfig.";

How about that?
```suggestion
      description = "Contents for configuration file. See <citerefentry><refentrytitle>pwmconfig</refentrytitle><manvolnum>8</manvolnum></citerefentry>.";
```
