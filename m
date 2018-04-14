From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brial: init at 1.2.3
Date: Sat, 14 Apr 2018 08:20:56 +0000
Message-ID: <38794.rc181545708@nixpkgs.nixlore.dev>
In-Reply-To: <38794.patch.8b5ecf9141de@nixpkgs.nixlore.dev>
References: <38794@nixpkgs.nixlore.dev> <38794.patch.8b5ecf9141de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38794#discussion_r181545708
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/brial/default.nix b/pkgs/development/libraries/science/math/brial/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkgconfig
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/BRiAl/BRiAl;

`inherit (src.meta) homepage`
