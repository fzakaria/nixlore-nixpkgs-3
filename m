From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doh-proxy: 0.0.8 -> 0.0.9
Date: Wed, 07 Aug 2019 16:59:07 +0000
Message-ID: <66118.rc311660969@nixpkgs.nixlore.dev>
In-Reply-To: <66118.rc311581146@nixpkgs.nixlore.dev>
References: <66118@nixpkgs.nixlore.dev> <66118.rc311581146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66118#discussion_r311660969
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unittest-data-provider/default.nix b/pkgs/development/python-modules/unittest-data-provider/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1gn2ka4vqpayx4cpbp8712agqjh3wdpk9smdxnp709ccc2v7zg46";
> +  };
> +
> +  meta = with lib; {
> +    description = "PHPUnit-like @dataprovider decorator for unittest";
> +    homepage = https://github.com/yourlabs/unittest-data-provider;
> +    license = licenses.free;

hmm, guess I overlooked that, used to seeing a LICENSE file
