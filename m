From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add `stubby` DNS-over-TLS service module
Date: Sun, 08 Apr 2018 13:11:28 +0000
Message-ID: <38586.rc179947274@nixpkgs.nixlore.dev>
In-Reply-To: <38586.r110286890@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev> <38586.r110286890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586#discussion_r179947274
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/stubby.nix b/nixos/modules/services/networking/stubby.nix
> @@ -0,0 +1,195 @@
> [...]
> +        - digest: "sha256"
> +          value: cE2ecALeE5B+urJhDrJlVFmf38cJLAvqekONvjvpqUA=
> +    - address_data: 2a04:b900:0:100::38
> +      tls_auth_name: "getdnsapi.net"
> +      tls_pubkey_pinset:
> +        - digest: "sha256"
> +          value: foxZRnIh9gZpWnl+zEiKa0EJ2rdCGroMWm02gaxSc9Q=
> +  '';

Can you make a comment on where to find these values?
