From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 242 -> 243
Date: Sat, 07 Sep 2019 13:26:02 +0000
Message-ID: <68096.rc321969019@nixpkgs.nixlore.dev>
In-Reply-To: <68096.patch.9c06aae94ad4@nixpkgs.nixlore.dev>
References: <68096@nixpkgs.nixlore.dev> <68096.patch.9c06aae94ad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68096#discussion_r321969019
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -16,26 +16,18 @@
> [...]
> +  version = "243";
>    pname = "systemd";
>  
>    # When updating, use https://github.com/systemd/systemd-stable tree, not the development one!
>    # Also fresh patches should be cherry-picked from that tree to our current one.
>    src = fetchFromGitHub {
> -    owner = "NixOS";
> +    owner = "andir";

TODO: push this to NixOS/systemd
