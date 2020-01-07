From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycm: init at 2.5
Date: Tue, 07 Jan 2020 21:15:34 +0000
Message-ID: <77275.rc363954219@nixpkgs.nixlore.dev>
In-Reply-To: <77275.rc363948808@nixpkgs.nixlore.dev>
References: <77275@nixpkgs.nixlore.dev> <77275.rc363948808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77275#discussion_r363954219
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycm/default.nix b/pkgs/development/python-modules/pycm/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner  = "sepandhaghighi";
> +    repo   = pname;
> +    rev    = "v${version}";
> +    sha256 = "0zfv20hd7zq95sflsivjk47b0sm7q76w7fv2i2mafn83ficzx0p0";
> +  };
> +
> +  # remove a trivial dependency on the author's `art` Python ASCII art library
> +  patchPhase = ''

Changed.
