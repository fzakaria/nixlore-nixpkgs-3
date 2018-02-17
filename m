From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avidemux: rewrite derivation
Date: Sat, 17 Feb 2018 17:34:10 +0000
Message-ID: <35080.rc168927706@nixpkgs.nixlore.dev>
In-Reply-To: <35080.patch.daf7304bd2ee@nixpkgs.nixlore.dev>
References: <35080@nixpkgs.nixlore.dev> <35080.patch.daf7304bd2ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35080#discussion_r168927706
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/avidemux/default.nix b/pkgs/applications/video/avidemux/default.nix
> @@ -12,122 +13,73 @@
> [...]
> +
> +    fixupPhase
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = http://fixounet.free.fr/avidemux/;
> +    description = "Free video editor designed for simple video editing tasks";
> +    maintainers = with maintainers; [ viric abbradar ma27 ];

@viric @abbradar is it ok to keep you as maintainers as I changed way to much in this derivation :)
