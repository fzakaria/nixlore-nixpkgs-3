From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS Python test driver: Python package and Sphinx docs
Date: Mon, 25 Nov 2019 07:17:53 +0000
Message-ID: <73496.c558024044@nixpkgs.nixlore.dev>
In-Reply-To: <73496@nixpkgs.nixlore.dev>
References: <73496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73496#issuecomment-558024044
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To check it out,
> 
> ```
> cd nixos/lib && firefox $(nix-build -A testDriver.devdoc testing-python.nix)/html/index.html
> ```

Will this hint be put somewhere in the documentation or so? I can imagine that especially beginners will not find it at first if it's not included in the standard documentation of neither nixos nor nixpkgs.
