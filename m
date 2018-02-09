From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] papis: init at 0.5.2 + dependencies
Date: Fri, 09 Feb 2018 16:46:06 +0000
Message-ID: <34761.rc167282123@nixpkgs.nixlore.dev>
In-Reply-To: <34761.rc167274772@nixpkgs.nixlore.dev>
References: <34761@nixpkgs.nixlore.dev> <34761.rc167274772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34761#discussion_r167282123
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-magic/default.nix b/pkgs/development/python-modules/python-magic/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "0.4.13";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "128j9y30zih6cyjyjnxhghnvpjm8vw40a1q7pgmrp035yvkaqkk0";
> +  };
> +
> +  propagatedBuildInputs = [ file ];

removed
