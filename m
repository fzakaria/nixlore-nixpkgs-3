From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system/boot/initrd-openvpn: New openvpn options for initrd
Date: Tue, 30 Jun 2020 22:15:42 +0000
Message-ID: <63165.rc448009873@nixpkgs.nixlore.dev>
In-Reply-To: <63165.rc433781276@nixpkgs.nixlore.dev>
References: <63165@nixpkgs.nixlore.dev> <63165.rc433781276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63165#discussion_r448009873
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/initrd-network-openvpn/default.nix b/nixos/tests/initrd-network-openvpn/default.nix
> @@ -0,0 +1,150 @@
> [...]
> +        { ... }:
> +        {
> +          virtualisation.vlans = [ 2 ];
> +        };
> +  };
> +
> +
> +  testScript =

Testing is now ported to python.
