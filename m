From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.django_nose: 1.4.5 -> 1.4.6
Date: Sun, 18 Nov 2018 20:32:39 +0000
Message-ID: <50619.c439723367@nixpkgs.nixlore.dev>
In-Reply-To: <50619@nixpkgs.nixlore.dev>
References: <50619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50619#issuecomment-439723367
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50619&attempt_id=e265f94c-5b46-43a0-a029-057022654879)

Attempted: python2Packages.django_hijack, python3Packages.django_hijack

Partial log (click to expand)
```
----------------------------------------------------------------------
Ran 34 tests in 3.957s

OK (SKIP=2)
 OK
Destroying test database for alias 'default' (':memory:')...
/build/source
cannot link '/nix/store/.links/17gqfhsdrz94mlq9zxg3daf2v4q0dpnccsr280nhn84zjr0xxlna' to '/nix/store/20awa6wmsdhnjcqla803ba7r4k0rhpga-python2.7-django-hijack-2.1.9/lib/python2.7/site-packages/hijack/tests/urls.pyc': No space left on device
/nix/store/20awa6wmsdhnjcqla803ba7r4k0rhpga-python2.7-django-hijack-2.1.9
/nix/store/9ix5fbd3lq7xqmm66cbr3cv9c1zam1dz-python3.6-django-hijack-2.1.9
```
