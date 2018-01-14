From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytorch-0.3 with cuda and cudnn
Date: Sun, 14 Jan 2018 13:51:11 +0000
Message-ID: <32438.c357513269@nixpkgs.nixlore.dev>
In-Reply-To: <32438@nixpkgs.nixlore.dev>
References: <32438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32438#issuecomment-357513269
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tcosmo, personally I just cherry-picked top two commits to channels/nixos-17.09. Now I can run pytorch like this:
> nix-shell  -p python3Packages.ipython  -p python3Packages.pytorchWithCuda

You may find this link useful: http://anderspapitto.com/posts/2015-11-01-nixos-with-local-nixpkgs-checkout.html
