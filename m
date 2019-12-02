From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] gawkextlib: init at unstable
Date: Mon, 02 Dec 2019 01:25:47 +0000
Message-ID: <51721.rc352391361@nixpkgs.nixlore.dev>
In-Reply-To: <51721.patch.a91b974e6b89@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev> <51721.patch.a91b974e6b89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721#discussion_r352391361
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3393,6 +3393,12 @@ in
>      inherit (darwin) locale;
>    };
>  
> +  gawk-with-extensions = callPackage ../tools/text/gawk/gawk-with-extensions.nix {
> +    inherit gawk;

This line is not needed.
