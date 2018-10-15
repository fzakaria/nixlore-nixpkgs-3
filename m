From: "jeroendehaas" <jeroendehaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmt: init at 5.2.1
Date: Mon, 15 Oct 2018 13:32:35 +0000
Message-ID: <48428.rc225165950@nixpkgs.nixlore.dev>
In-Reply-To: <48428.rc225056622@nixpkgs.nixlore.dev>
References: <48428@nixpkgs.nixlore.dev> <48428.rc225056622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48428#discussion_r225165950
X-GitHub-Login: jeroendehaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    url = "https://github.com/fmtlib/fmt/archive/${version}.tar.gz";
> +    sha256 = "3c812a18e9f72a88631ab4732a97ce9ef5bcbefb3235e9fd465f059ba204359b";
> +  };
> +  nativeBuildInputs = [ cmake ];
> +  cmakeFlags = [ "-DFMT_TEST=no"
> +                 "-DBUILD_SHARED_LIBS=TRUE" ];
> +  meta = with stdenv.lib; {
> +    homepage = "http://fmtlib.net/";

Changed
