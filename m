From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Mon, 21 Jan 2019 16:03:15 +0000
Message-ID: <54425.rc249504667@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc249489869@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc249489869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249504667
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atpublic/default.nix b/pkgs/development/python-modules/atpublic/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  # TypeError: calling <function public at 0x7ffff26dbb70> returned None, not a test
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://public.readthedocs.io/en/latest/";
> +    description = "@public for populating __all__";

Missing?
