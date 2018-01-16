From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn: add option to store credentials
Date: Tue, 16 Jan 2018 02:39:51 +0000
Message-ID: <33890.rc161650213@nixpkgs.nixlore.dev>
In-Reply-To: <33890.rc161521343@nixpkgs.nixlore.dev>
References: <33890@nixpkgs.nixlore.dev> <33890.rc161521343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33890#discussion_r161650213
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
> @@ -161,6 +166,27 @@ in
>              '';
>            };
>  
> +          authUserPass = mkOption {

See https://github.com/NixOS/nix/issues/8 and https://github.com/NixOS/rfcs/pull/5
It's not trivial to solve. Therefore we need to live with the status quo.
