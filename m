From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-boot: allow setting editor security option
Date: Fri, 13 Jan 2017 18:44:08 +0000
Message-ID: <21853.rc96048771@nixpkgs.nixlore.dev>
In-Reply-To: <21853.patch.fb5a6d53d846@nixpkgs.nixlore.dev>
References: <21853@nixpkgs.nixlore.dev> <21853.patch.fb5a6d53d846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21853#discussion_r96048771
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -36,6 +38,20 @@ in {
> [...]
> +    editor = mkOption {
> +      default = true;
> +
> +      type = types.bool;
> +
> +      description = ''
> +        Whether to allow editing the kernel command-line before
> +        boot. It is recommended to set this to false, as it allows

Who recommends it be set to false?
