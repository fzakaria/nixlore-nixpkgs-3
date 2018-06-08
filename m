From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard: 0.0.20180524 -> 0.0.20180531
Date: Fri, 08 Jun 2018 15:32:48 +0000
Message-ID: <41649.rc194096163@nixpkgs.nixlore.dev>
In-Reply-To: <41649.rc194078531@nixpkgs.nixlore.dev>
References: <41649@nixpkgs.nixlore.dev> <41649.rc194078531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41649#discussion_r194096163
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wireguard-tools/default.nix b/pkgs/tools/networking/wireguard-tools/default.nix
> @@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
>  
>    src = fetchzip {
>      url = "https://git.zx2c4.com/WireGuard/snapshot/WireGuard-${version}.tar.xz";
> -    sha256 = "ff653095cc0e4c491ab6cd095ddf5d1db207f48f947fb92873a73220363f423c";
> +    sha256 = "0944zxmpx2cs71nxl7rcyhpqlwplkzd7jsf1n66vflngw2sjxm03";

Interesting. I didn't know Nix could do this. How does it know which type of checksum it is? Does it just trial check all possibilities? Or does that hex string have a type built in somewhere?
