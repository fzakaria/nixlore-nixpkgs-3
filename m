From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.xkbcommon does not build
Date: Thu, 18 Jun 2015 18:03:15 +0000
Message-ID: <8389.c113241408@nixpkgs.nixlore.dev>
In-Reply-To: <8389@nixpkgs.nixlore.dev>
References: <8389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8389#issuecomment-113241408
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works fine in `master` after 84235ff763ee77058032319f791fb1d49c9695d8:
```
$ nix-build '<nixpkgs>' -A haskellPackages.xkbcommon
/nix/store/aw3wh8p0b694dz9zfz2j031iqbhqczxc-haskell-xkbcommon-0.0.1
```
