From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] websurfx: 1.29.9 -> 1.31.1
Date: Sun, 27 Dec 2026 21:40:54 +0000
Message-ID: <607589.rc5068614671@nixpkgs.nixlore.dev>
In-Reply-To: <607589.rc5068462140@nixpkgs.nixlore.dev>
References: <607589@nixpkgs.nixlore.dev> <607589.rc5068462140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607589#discussion_r5068614671
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

Yep, good catch
