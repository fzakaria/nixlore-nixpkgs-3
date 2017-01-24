From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] trezord: init at 1.2.0
Date: Tue, 24 Jan 2017 01:02:32 +0000
Message-ID: <22054.rc97454169@nixpkgs.nixlore.dev>
In-Reply-To: <22054.patch.4286beae9bcb@nixpkgs.nixlore.dev>
References: <22054@nixpkgs.nixlore.dev> <22054.patch.4286beae9bcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22054#discussion_r97454169
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/trezord.nix b/nixos/modules/services/hardware/trezord.nix
> @@ -0,0 +1,71 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Enable Trezor bridge daemon, for use with Trezor hardware bitcoin wallets.
> +        '';
> +      };
> +
> +      user = mkOption {

What is the use case for running as a user other than the default?
