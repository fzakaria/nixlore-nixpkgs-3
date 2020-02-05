From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyosmium: init at 2.15.3
Date: Wed, 05 Feb 2020 08:40:15 +0000
Message-ID: <79241.c582299415@nixpkgs.nixlore.dev>
In-Reply-To: <79241@nixpkgs.nixlore.dev>
References: <79241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79241#issuecomment-582299415
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is that intended and acceptable or should they be split out into a separate application derivation?

I guess it's OK, [manual](https://nixos.org/nixpkgs/manual/#user-guide) provides no farther details:

> In the case of Python on Nix, an important distinction is made between whether the package is considered **primarily** an application, or whether it should be used as a library, i.e., of **primary** interest are the modules in site-packages that should be importable.

For example `pythonPackages.Fabric` brings executables as well.
