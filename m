From: "randoneering" <randoneering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neon-cli: init at 9.22.2
Date: Fri, 27 Nov 2026 02:22:15 +0000
Message-ID: <553137.rc4715046259@nixpkgs.nixlore.dev>
In-Reply-To: <553137.rc4658228560@nixpkgs.nixlore.dev>
References: <553137@nixpkgs.nixlore.dev> <553137.rc4658228560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553137#discussion_r4715046259
X-GitHub-Login: randoneering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127022215.8F4pDTM39KIYEjiOfru4tNmeWHu3BgHuzP1BDDcASiY@z>

> diff --git a/pkgs/by-name/ne/neon-cli/package.nix b/pkgs/by-name/ne/neon-cli/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +        fetchurl {
> +          url = "https://registry.npmjs.org/neon/-/neon-${finalAttrs.version}.tgz";
> +          hash = "sha256-LJg1/v/Wfit1ITtLr9SRGn3a9SgkJIWWR5rK3Dj24OY=";
> +        }
> +      } -C $out --strip-components=1
> +      cp ${./package-lock.json} $out/package-lock.json
> +    '';
> +  };

Fixed-thanks for the call out
