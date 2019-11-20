From: "thefenriswolf" <thefenriswolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tensorman: init at 0.1.0
Date: Wed, 20 Nov 2019 09:32:37 +0000
Message-ID: <73452.rc348374705@nixpkgs.nixlore.dev>
In-Reply-To: <73452.rc348126907@nixpkgs.nixlore.dev>
References: <73452@nixpkgs.nixlore.dev> <73452.rc348126907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73452#discussion_r348374705
X-GitHub-Login: thefenriswolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tensorman/default.nix b/pkgs/tools/misc/tensorman/default.nix
> @@ -0,0 +1,23 @@
> [...]
> + src = fetchFromGitHub {
> +    owner = "pop-os";
> +    repo = "tensorman";
> +    rev = version;
> +    sha256 = "0ywb53snvymmwh10hm6whckz7dwmpqa4rxiggd24y178jdfrm2ns";
> +};
> +buildInputs = [ pkgconfig openssl ];
> +cargoSha256 = "1gh5w6zzrvjk60bqaf355fagijy723rvmqjh4laksd96pmzdfwn9";

fixed
