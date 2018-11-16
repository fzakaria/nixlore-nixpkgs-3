From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS services: When to have a package option
Date: Fri, 16 Nov 2018 22:08:04 +0000
Message-ID: <50476.c439544164@nixpkgs.nixlore.dev>
In-Reply-To: <50476@nixpkgs.nixlore.dev>
References: <50476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50476#issuecomment-439544164
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I favor the idea of using overlays here. You should be able to accomplish the same thing as the package option with a simple overlay of pkgs. This works without the extra code of implementing and documenting extra options.
