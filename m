From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: Add rc-manager option
Date: Fri, 24 May 2019 07:35:22 +0000
Message-ID: <61949.rc287245862@nixpkgs.nixlore.dev>
In-Reply-To: <61949.rc287120449@nixpkgs.nixlore.dev>
References: <61949@nixpkgs.nixlore.dev> <61949.rc287120449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61949#discussion_r287245862
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -283,6 +284,81 @@ in {
> [...]
> +        default = "resolvconf";
> +        description = ''
> +          Set the <literal>resolv.conf</literal> management mode.
> +          </para>
> +          <para>
> +          Options:
> +          <variablelist>
> +          <varlistentry>

Sure! For consistency, we should do this for dns as well.
