From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20170810 -> 0.0.20170918
Date: Tue, 19 Sep 2017 07:36:31 +0000
Message-ID: <29551.rc139616716@nixpkgs.nixlore.dev>
In-Reply-To: <29551.patch.668d49253301@nixpkgs.nixlore.dev>
References: <29551@nixpkgs.nixlore.dev> <29551.patch.668d49253301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29551#discussion_r139616716
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wireguard/default.nix b/pkgs/os-specific/linux/wireguard/default.nix
> @@ -6,17 +6,17 @@ assert kernel != null -> stdenv.lib.versionAtLeast kernel.version "3.10";
> [...]
> +    sha256 = "e083f18596574fb7050167090bfb4db4df09a1a99f3c1adc77f820c166368881";
>    };
>  
>    meta = with stdenv.lib; {
>      homepage     = https://www.wireguard.com/;
>      downloadPage = https://git.zx2c4.com/WireGuard/refs/;
> -    description  = "A prerelease of an experimental VPN tunnel which is not to be depended upon for security";
> +    description  = "State of the art secure network tunnel living in the Linux kernel";

So it is not a prelease anymore?
