From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] websurfx: 1.29.9 -> 1.31.1
Date: Sun, 27 Dec 2026 21:03:01 +0000
Message-ID: <607589.rc5068462140@nixpkgs.nixlore.dev>
In-Reply-To: <607589.patch.973857b76cfb@nixpkgs.nixlore.dev>
References: <607589@nixpkgs.nixlore.dev> <607589.patch.973857b76cfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607589#discussion_r5068462140
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227210301.BhVxlSczKgffxfAvY9c0Qfja4fFvLnU1lTVZJtiRyjI@z>

> diff --git a/pkgs/by-name/we/websurfx/package.nix b/pkgs/by-name/we/websurfx/package.nix
> @@ -1,26 +1,34 @@
> [...]
>    };
>  
>    nativeBuildInputs = [ pkg-config ];
>  
> -  buildInputs = [ openssl ];
> +  buildInputs = [
> +    aws-lc
> +    openssl

Should no longer depend on openssl?
