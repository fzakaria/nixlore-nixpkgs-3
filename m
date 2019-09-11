From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Named Data Networking (NDN) Tools
Date: Wed, 11 Sep 2019 10:05:15 +0000
Message-ID: <26923.rc323160013@nixpkgs.nixlore.dev>
In-Reply-To: <26923.patch.884593b3c727@nixpkgs.nixlore.dev>
References: <26923@nixpkgs.nixlore.dev> <26923.patch.884593b3c727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26923#discussion_r323160013
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ndn-cxx/default.nix b/pkgs/development/libraries/ndn-cxx/default.nix
> @@ -1,24 +1,37 @@
> [...]
> -    rev = "a3bf4319ed483a4a6fe2c96b79ec4491d7217f00";
> -    sha256 = "076jhrjigisqz5n8dgxwd5fhimg69zhm834m7w9yvf9afgzrr50h";
> +    rev = "ndn-cxx-${version}";
> +    sha256 = "06q4bsl63bn5h9csdyz883qpak67511w5d7xl3z5364pmjfwvji2";
>    };
> +
>    nativeBuildInputs = [ pkgconfig wafHook ];
>    buildInputs = [ openssl doxygen boost sqlite python pythonPackages.sphinx];

also doxygen, python and sphinx should be in nativeBuildInputs
