From: "svantepolk" <svantepolk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] raylib: Init at 2.6.0
Date: Wed, 01 Apr 2020 09:37:40 +0000
Message-ID: <83861.rc401483760@nixpkgs.nixlore.dev>
In-Reply-To: <83861.rc401064003@nixpkgs.nixlore.dev>
References: <83861@nixpkgs.nixlore.dev> <83861.rc401064003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83861#discussion_r401483760
X-GitHub-Login: svantepolk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libraylib/default.nix b/pkgs/development/libraries/libraylib/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = {
> +    description = "A simple and easy-to-use library to enjoy videogames programming";
> +    repo = "raylib";
> +    owner = "raysan5";
> +    license = stdenv.lib.licenses.zlib;
> +    maintainers = [ stdenv.lib.mantainers.svantepolk ];
> +    rev = version;
> +    sha256 = hash;

Mistakenly merged from a prior git source configuration I was trying. I've addressed this in a fixup.
