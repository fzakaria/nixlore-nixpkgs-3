From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add libirecovery and idevicerestore
Date: Sun, 14 Apr 2019 14:21:37 +0000
Message-ID: <59427.rc275159307@nixpkgs.nixlore.dev>
In-Reply-To: <59427.patch.0f206b3e73f7@nixpkgs.nixlore.dev>
References: <59427@nixpkgs.nixlore.dev> <59427.patch.0f206b3e73f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59427#discussion_r275159307
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/idevicerestore/default.nix b/pkgs/tools/misc/idevicerestore/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    sha256 = "17lisl7ll43ixl1zqwchn7jljrdyl2p9q99w30i6qaci71mas37m";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkgconfig
> +
> +    curl

curl should probably be a buildInput instead.
