From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add/Update python packages
Date: Fri, 19 Jul 2019 07:00:32 +0000
Message-ID: <64962.rc305224316@nixpkgs.nixlore.dev>
In-Reply-To: <64962.patch.7b315f9f3f4c@nixpkgs.nixlore.dev>
References: <64962@nixpkgs.nixlore.dev> <64962.patch.7b315f9f3f4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64962#discussion_r305224316
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snowflake-connector-python/default.nix b/pkgs/development/python-modules/snowflake-connector-python/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  version = "1.8.5";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0ll1brxs933za18hcsc3lrykk9x9yczyv3qs13zv3ql60pxfdmcn";
> +  };
> +
> +  buildInputs = [

wrong input type
