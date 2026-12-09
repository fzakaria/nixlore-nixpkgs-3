From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Wed, 09 Dec 2026 03:03:52 +0000
Message-ID: <598757.rc4851029090@nixpkgs.nixlore.dev>
In-Reply-To: <598757.rc4833359935@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.rc4833359935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4851029090
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209030352.INfYLy5GWhK4DZV5UQrR5AM8BZigJYNL58lDKJV1nhE@z>

> diff --git a/pkgs/by-name/li/libdivide/package.nix b/pkgs/by-name/li/libdivide/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-caEHdgSW3I0onp/XErXtduckpFCXwrcCvMctdtJKfh8=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = {
> +    description = "Fast integer division by constants";
> +    homepage = "https://github.com/ridiculousfish/libdivide";

https://github.com/NixOS/nixpkgs/pull/598757/changes/a637ba2f248b8467bf14effce60e1595ccd0ce32
