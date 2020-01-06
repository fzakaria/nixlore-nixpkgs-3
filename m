From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.colormath: init at 3.0.0
Date: Mon, 06 Jan 2020 02:21:11 +0000
Message-ID: <76962.c570978865@nixpkgs.nixlore.dev>
In-Reply-To: <76962@nixpkgs.nixlore.dev>
References: <76962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76962#issuecomment-570978865
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also like for you to add yourself as a maintainer :) #76640 is a good example of commit structure :). If you do, the commit history should be:
```
maintainers: add jonathanreeve
pythonPackages.colormath: init at 3.0.0
```
```
attribute 'JonathanReeve' missing, at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/eval-1-lassulus.ewr1.nix.ci/pkgs/development/python-modules/colormath/default.nix:27:21
```
there should be 2 commits, one adding you as a maintainer in maintainers.nix, and the other adding the package
