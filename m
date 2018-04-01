From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.kmsxx: fix build
Date: Sun, 01 Apr 2018 22:38:02 +0000
Message-ID: <38147.c377822280@nixpkgs.nixlore.dev>
In-Reply-To: <38147@nixpkgs.nixlore.dev>
References: <38147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38147#issuecomment-377822280
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did that `overrideCC` for the non-python  `kmsxx` package previously and tried to do the same for the python packages built from `pkgs/top-level/python-packages.nix` but that did not work. Is there another way? 
Edit: This is a weird expression because it is referenced from both all-packages.nix and python-packages.nix
