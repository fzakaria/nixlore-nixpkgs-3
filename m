From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: Add rc-manager option
Date: Thu, 23 May 2019 20:26:44 +0000
Message-ID: <61949.rc287120449@nixpkgs.nixlore.dev>
In-Reply-To: <61949.patch.662229dffbc5@nixpkgs.nixlore.dev>
References: <61949@nixpkgs.nixlore.dev> <61949.patch.662229dffbc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61949#discussion_r287120449
X-GitHub-Login: worldofpeace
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

This is pretty much documented at https://developer.gnome.org/NetworkManager/stable/NetworkManager.conf.html
"`main` section" "rc-manager". Can't we link there?
