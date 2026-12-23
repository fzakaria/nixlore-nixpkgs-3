From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ob-xf: 1.0.3 -> 1.1.1
Date: Wed, 23 Dec 2026 18:57:24 +0000
Message-ID: <605904.rc5037243017@nixpkgs.nixlore.dev>
In-Reply-To: <605904.rc5036643522@nixpkgs.nixlore.dev>
References: <605904@nixpkgs.nixlore.dev> <605904.rc5036643522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605904#discussion_r5037243017
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223185724.2DZDnXIVarps0BwM-cTjTgAbyYu2y3I4PbmeNUVTRZ0@z>

> diff --git a/pkgs/by-name/ob/ob-xf/package.nix b/pkgs/by-name/ob/ob-xf/package.nix
> @@ -19,26 +20,32 @@
> [...]
> +
> +      cat > BUILD_VERSION <<EOF
> +      SST_VERSION_INFO
> +      dbce2e0e
> +      v${finalAttrs.version}
> +      main
> +      EOF
>    '';

I did this, and upgraded the pkg to the newest release.
Will push when it finishes building.
