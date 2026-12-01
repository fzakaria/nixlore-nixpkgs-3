From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anomaly-hex: 3.4.0 -> 3.9.1
Date: Tue, 01 Dec 2026 17:44:38 +0000
Message-ID: <595970.rc4758380346@nixpkgs.nixlore.dev>
In-Reply-To: <595970.patch.f38aea828892@nixpkgs.nixlore.dev>
References: <595970@nixpkgs.nixlore.dev> <595970.patch.f38aea828892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595970#discussion_r4758380346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201174438.CMXxea-iPLWKnPzxSrA2lQwiZhVZ_o6rflhydKkfXw0@z>

> diff --git a/pkgs/by-name/an/anomaly-hex/package.nix b/pkgs/by-name/an/anomaly-hex/package.nix
> @@ -51,6 +56,30 @@ let
>      ];
>    };
>  
> +  # The Darwin zip is a fixed-output derivation for aarch64-darwin, which a Linux
> +  # builder cannot build, so its hash is prefetched and written in directly

Why can't the src not be fetched from linux?
