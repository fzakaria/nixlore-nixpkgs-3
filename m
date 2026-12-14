From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weavon: init at 0.3.3
Date: Mon, 14 Dec 2026 16:06:12 +0000
Message-ID: <602159.rc4916008154@nixpkgs.nixlore.dev>
In-Reply-To: <602159.rc4907930770@nixpkgs.nixlore.dev>
References: <602159@nixpkgs.nixlore.dev> <602159.rc4907930770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602159#discussion_r4916008154
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214160612.1fUbaJ2TW1aOqN_5wnEmVC2JSdcLEqpmElTem8fFwWA@z>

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

I copied the description from the README. But I also think that it's remarkable, especially that PDF generation does not need texlive.
