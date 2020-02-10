From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python3 Packages - digi-xbee and srp
Date: Mon, 10 Feb 2020 07:47:52 +0000
Message-ID: <79688.rc376905326@nixpkgs.nixlore.dev>
In-Reply-To: <79688.patch.05082fd8de33@nixpkgs.nixlore.dev>
References: <79688@nixpkgs.nixlore.dev> <79688.patch.05082fd8de33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79688#discussion_r376905326
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/srp/default.nix b/pkgs/development/python-modules/srp/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    inherit pname version;
> +    sha256 = "d5b8ed6dc7d3ae2845a16590ef37763bbf15d6049848b85a8c96dfb8a83c984a";
> +  };
> +
> +  propagatedBuildInputs = [ six ];
> +
> +  # Package doesn't distribute tests.
> +  doCheck = false;

please include tests, pull source from github if needed.
