From: "abanksss" <abanksss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/freshrss: add Apache and OIDC support
Date: Wed, 30 Dec 2026 04:55:44 +0000
Message-ID: <595963.rc5094457352@nixpkgs.nixlore.dev>
In-Reply-To: <595963.rc4811740950@nixpkgs.nixlore.dev>
References: <595963@nixpkgs.nixlore.dev> <595963.rc4811740950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595963#discussion_r5094457352
X-GitHub-Login: abanksss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230045544.rL601BjQ-V7hJ4VCQslJ6bAGV4uhVBD90ME7VxzJhAs@z>

> diff --git a/pkgs/by-name/mo/mod_auth_openidc/package.nix b/pkgs/by-name/mo/mod_auth_openidc/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-7OABctSDC3ex7t3m5inMARPZ3TDvYI4Qei3CHQnYez0=";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkg-config
> +    libtool

Removed and successfully rebuilt the package.
