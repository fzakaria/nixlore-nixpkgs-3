From: "despairblue" <despairblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchcargo is non-deterministic
Date: Wed, 24 Aug 2016 15:53:59 +0000
Message-ID: <14125.c242116427@nixpkgs.nixlore.dev>
In-Reply-To: <14125@nixpkgs.nixlore.dev>
References: <14125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14125#issuecomment-242116427
X-GitHub-Login: despairblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar :confused: Is there any documentation you could point me too. I know how I would to it for packages that I install as a user:
1. checking out nixpkgs repo
2. find the last commit that build for unstable on hydra
3. check that out
4. change the exa's default.nix file
   5 run `nix-env -f ~/git/nixpkgs -i exa`

But I think it's also possible to override it in a nix expression, like the one in `/etc/nixos/configuration.nix`, since I installed it as a systems package. The thing is that all ressources I find either explain how to do it for [`.nixpkgs/config.nix`](https://nixos.org/wiki/Nix_Modifying_Packages#Overriding_Existing_Packages) or are [that much out of date](https://stackoverflow.com/questions/29075927/how-to-modify-a-nixos-package-configuration) that they link to [non existent documentation](https://nixos.org/nixos/manual/sec-package-management.html#sec-customising-packages)
