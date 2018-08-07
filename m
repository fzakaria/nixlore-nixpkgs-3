From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Feature/brother ql
Date: Tue, 07 Aug 2018 23:32:48 +0000
Message-ID: <44646.rc208416433@nixpkgs.nixlore.dev>
In-Reply-To: <44646.patch.36f7740fd5cb@nixpkgs.nixlore.dev>
References: <44646@nixpkgs.nixlore.dev> <44646.patch.36f7740fd5cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44646#discussion_r208416433
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/packbits/default.nix b/pkgs/development/python-modules/packbits/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +    sha256 = "bc6b370bb34e04ac8cfa835e06c0484380affc6d593adb8009dd6c0f7bfff034";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "PackBits encoder/decoder for Python";
> +    homepage = https://github.com/psd-tools/packbits;
> +    license = [ licenses.bsd2 ];
> +    maintainers = with maintainers; [ ];

Maintainer required
