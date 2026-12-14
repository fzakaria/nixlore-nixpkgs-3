From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weavon: init at 0.3.3
Date: Mon, 14 Dec 2026 03:12:20 +0000
Message-ID: <602159.rc4907930770@nixpkgs.nixlore.dev>
In-Reply-To: <602159.patch.1654595581a0@nixpkgs.nixlore.dev>
References: <602159@nixpkgs.nixlore.dev> <602159.patch.1654595581a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602159#discussion_r4907930770
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214031220.fDgI-1WAzlVBEbg-nv3eC18SR2u3egcHa-oZqlX3na0@z>

> diff --git a/pkgs/by-name/we/weavon/package.nix b/pkgs/by-name/we/weavon/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Pandoc-compatible document converter written in Rust";
> +    longDescription = ''
> +      Weavon is a fast, single-binary document converter and publishing tool written in Rust.

I don’t think you need to refer to this as a “single binary”. Usually that’s a given xd
