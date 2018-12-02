From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxipng: 2.1.6 -> 2.1.8
Date: Sun, 02 Dec 2018 09:48:34 +0000
Message-ID: <51377.rc238091628@nixpkgs.nixlore.dev>
In-Reply-To: <51377.patch.6a0bbbdc5700@nixpkgs.nixlore.dev>
References: <51377@nixpkgs.nixlore.dev> <51377.patch.6a0bbbdc5700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51377#discussion_r238091628
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/oxipng/default.nix b/pkgs/tools/graphics/oxipng/default.nix
> @@ -1,17 +1,17 @@
> [...]
> -    sha256 = "0n3v2dxybfkf07hb4p2hbhhkwx907b85wzj8wa4whwil89igyrdm";
> +    sha256 = "18ld65vm58s6x918g6bhfkrg7lw2lca8daidv88ff14wm5khjvik";
>    };
>  
> -  cargoSha256 = "1ycacwhwbn27i81jpp55m1446b9a50knlqv0kzkjcv8yf27213y9";
> +  cargoSha256 = "034i8hgi0zgv085bimlja1hl3nd096rqpi167pw6rda5aj18c625";
>  
>    meta = with stdenv.lib; {

I would be interesting though, if we can enable this on aarch64 as well now.
