From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scylladb: init at 3.0.5
Date: Wed, 17 Jul 2019 10:17:13 +0000
Message-ID: <61438.rc304325342@nixpkgs.nixlore.dev>
In-Reply-To: <61438.patch.53a4c3511bd7@nixpkgs.nixlore.dev>
References: <61438@nixpkgs.nixlore.dev> <61438.patch.53a4c3511bd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61438#discussion_r304325342
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/thrift/0.10.nix b/pkgs/development/libraries/thrift/0.10.nix
> @@ -0,0 +1,39 @@
> [...]
> +  # TODO: package boost-test, so we can run the test suite. (Currently it fails
> +  # to find libboost_unit_test_framework.a.)
> +  configureFlags = [ "--enable-tests=no" ];
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "Library for scalable cross-language services";
> +    homepage = http://thrift.apache.org/;

Please quote.
