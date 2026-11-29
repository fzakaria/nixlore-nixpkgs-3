From: "panc0x" <panc0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resources: add patch for improved cgroup detection regex
Date: Sun, 29 Nov 2026 16:25:41 +0000
Message-ID: <584860.rc4732189916@nixpkgs.nixlore.dev>
In-Reply-To: <584860.rc4731850563@nixpkgs.nixlore.dev>
References: <584860@nixpkgs.nixlore.dev> <584860.rc4731850563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584860#discussion_r4732189916
X-GitHub-Login: panc0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129162541.eeP3uw2zCnGl_fmrXH-dHG2PVymlLK9kasdQgLOey00@z>

> diff --git a/pkgs/by-name/re/resources/package.nix b/pkgs/by-name/re/resources/package.nix
> @@ -74,6 +74,10 @@ stdenv.mkDerivation (finalAttrs: {
>      updateScript = nix-update-script { };
>    };
>  
> +  patches = [
> +    ./fix-cgroup-detection.patch

thanks, done
