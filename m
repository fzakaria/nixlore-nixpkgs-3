From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: add support for memtest86 EFI app
Date: Mon, 06 May 2019 19:39:35 +0000
Message-ID: <61036.rc281328933@nixpkgs.nixlore.dev>
In-Reply-To: <61036.rc281278908@nixpkgs.nixlore.dev>
References: <61036@nixpkgs.nixlore.dev> <61036.rc281278908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61036#discussion_r281328933
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -86,6 +88,19 @@ in {
> [...]
> +    memtest86 = {
> +      enable = mkOption {
> +        default = false;
> +        type = types.bool;
> +        description = ''
> +          Make MemTest86 available from the systemd-boot menu. MemTest86 is a
> +          program for testing memory.  MemTest86 is a non-open-source program, so
> +          this requires <literal>allowUnfree</literal> to be set to

^^ yheah I'm not going down that rabbit hole here and now!
My check was merely on the description clearly explaining the precondition on using this. ;)
