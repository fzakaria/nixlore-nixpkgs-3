From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] DHCPv6 improvements
Date: Sat, 14 Jan 2017 19:47:49 +0000
Message-ID: <21882.rc96122955@nixpkgs.nixlore.dev>
In-Reply-To: <21882.patch.1158eda66a76@nixpkgs.nixlore.dev>
References: <21882@nixpkgs.nixlore.dev> <21882.patch.1158eda66a76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21882#discussion_r96122955
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpd.nix b/nixos/modules/services/networking/dhcpd.nix
> @@ -29,131 +28,180 @@ let
> [...]
> +        }
> +        { hostName = "bar";
> +          ethernetAddress = "00:19:d1:1d:c4:9a";
> +          ipAddress = "192.168.1.11";
> +        }
> +      ];
> +      description = ''
> +	A list mapping Ethernet addresses to IPv${postfix} addresses for the

Indention. ;)
