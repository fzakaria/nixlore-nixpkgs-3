From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrum: 2.9.3 -> 3.0.2
Date: Wed, 15 Nov 2017 22:23:11 +0000
Message-ID: <31470.rc151270083@nixpkgs.nixlore.dev>
In-Reply-To: <31470.rc150386443@nixpkgs.nixlore.dev>
References: <31470@nixpkgs.nixlore.dev> <31470.rc150386443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31470#discussion_r151270083
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsonrpclib-pelix/default.nix b/pkgs/development/python-modules/jsonrpclib-pelix/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    sha256 = "1qs95vxplxwspbrqy8bvc195s58iy43qkf75yrjfql2sim8b25sl";
> +  };
> +
> +  meta = with lib; {
> +    description = "JSON RPC client library - Pelix compatible fork";
> +    homepage = https://pypi.python.org/pypi/jsonrpclib-pelix/;
> +    license = lib.licenses.asl20;
> +    maintainers = [ lib.maintainers.joachifm ];

I only care to the extent that it affects electrum, so wouldn't be maintaining it per se. It used to be internal to the electrum expression for that reason.
