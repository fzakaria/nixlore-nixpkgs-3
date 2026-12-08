From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Tue, 08 Dec 2026 01:16:00 +0000
Message-ID: <598757.rc4834506201@nixpkgs.nixlore.dev>
In-Reply-To: <598757.rc4833353550@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.rc4833353550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4834506201
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208011600.gJBuYt3e5tZlOxrXgQBsDDZoox3DLiigZnL3YjBJbcs@z>

> diff --git a/pkgs/by-name/li/libdivide/package.nix b/pkgs/by-name/li/libdivide/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    description = "Fast integer division by constants";
> +    homepage = "https://github.com/ridiculousfish/libdivide";
> +    license = [
> +      lib.licenses.boost
> +      lib.licenses.zlib
> +    ];
> +    platforms = lib.platforms.linux;
> +    maintainers = [ ];

🤦, thank you for catching these.
