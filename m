From: "oblivia-simplex" <oblivia-simplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updated Electrum-Dash Wallet Package
Date: Thu, 08 Feb 2018 11:26:53 +0000
Message-ID: <34720.rc166905942@nixpkgs.nixlore.dev>
In-Reply-To: <34720.rc166844131@nixpkgs.nixlore.dev>
References: <34720@nixpkgs.nixlore.dev> <34720.rc166844131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34720#discussion_r166905942
X-GitHub-Login: oblivia-simplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum-dash/default.nix b/pkgs/applications/misc/electrum-dash/default.nix
> @@ -1,12 +1,13 @@
> [...]
>    name = "electrum-dash-${version}";
> -  version = "2.4.1";
>  
>    src = fetchurl {
> -    url = "https://github.com/dashpay/electrum-dash/releases/download/v${version}/Electrum-DASH-${version}.tar.gz";
> -    sha256 = "02k7m7fyn0cvlgmwxr2gag7rf2knllkch1ma58shysp7zx9jb000";
> +    url = "https://github.com/akhavr/electrum-dash/releases/download/${version}/Electrum-DASH-${version}.tar.gz";
> +    #"https://github.com/dashpay/electrum-dash/releases/download/v${version}/Electrum-DASH-${version}.tar.gz";

whoops. i'd thought i'd deleted that. just a comment-out-the-code-while-i-check-to-make-sure-it-works kinda thing.
