From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a better pattern for using Nixpkgs config
Date: Sat, 18 Apr 2015 16:07:51 +0000
Message-ID: <7446.c94177245@nixpkgs.nixlore.dev>
In-Reply-To: <7446@nixpkgs.nixlore.dev>
References: <7446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7446#issuecomment-94177245
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would favour the middle idiom since there is one place, `all-packages.nix`, to look for all config options; the same idiom is used when we pass individual dependencies to the build expression and not just `pkgs`. I also however like the last one since it is more convenient from a package authoring viewpoint.
