From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brial: init at 1.2.3
Date: Sun, 15 Apr 2018 12:31:04 +0000
Message-ID: <38794.rc181581179@nixpkgs.nixlore.dev>
In-Reply-To: <38794.r112236163@nixpkgs.nixlore.dev>
References: <38794@nixpkgs.nixlore.dev> <38794.r112236163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38794#discussion_r181581179
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost-test/default.nix b/pkgs/development/libraries/boost-test/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    mkdir -p $out
> +    cp -r include $out/include
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = http://boost.org/libs/test;
> +    description = "Boost.org test module";
> +    license = {

There is `licenses.boost`.
