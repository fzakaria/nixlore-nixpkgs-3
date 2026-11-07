From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aria2-next: init at 3.1.5
Date: Sat, 07 Nov 2026 10:27:56 +0000
Message-ID: <548401.rc4501306728@nixpkgs.nixlore.dev>
In-Reply-To: <548401.patch.b46eb7271229@nixpkgs.nixlore.dev>
References: <548401@nixpkgs.nixlore.dev> <548401.patch.b46eb7271229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548401#discussion_r4501306728
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261107102756.6pFvFTRCBgrvTi0wC_2ecWl_N-ehMYRldizgzK_VL6I@z>

> diff --git a/pkgs/by-name/ar/aria2-next/package.nix b/pkgs/by-name/ar/aria2-next/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    longDescription = ''
> +      Aria2 Next is an actively maintained download engine and the embedded engine used by Rayburst.
> +      HTTP, HTTPS, SFTP, Metalink, ED2K, RPC, and libaria2 remain supported.
> +      HTTP, HTTPS, SFTP, and Metalink payload transfers use libcurl 8.21 with nghttp2.
> +      BitTorrent uses libtorrent-rasterbar 2.1.
> +      FTP and the former custom stream protocol stacks have been removed.
> +    '';
> +    mainProgram = "aria2-next";

you have it already, perfect
