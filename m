From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiokafka: init at 0.5.2
Date: Mon, 16 Dec 2019 20:42:14 +0000
Message-ID: <75792.rc358453420@nixpkgs.nixlore.dev>
In-Reply-To: <75792.patch.cc75a96c1cad@nixpkgs.nixlore.dev>
References: <75792@nixpkgs.nixlore.dev> <75792.patch.cc75a96c1cad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75792#discussion_r358453420
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiokafka/default.nix b/pkgs/development/python-modules/aiokafka/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    owner = "aio-libs";
> +    repo = "aiokafka";
> +    rev = "v${version}";
> +    sha256 = "062kqsq75fi5pbpqf2a8nxm43pxpr6bwplg6bp4nv2a68r850pki";
> +  };
> +
> +  buildInputs = [
> +    cython zlib

cython should go in nativeBuildInputs
