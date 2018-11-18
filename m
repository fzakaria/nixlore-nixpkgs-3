From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.django_nose: 1.4.5 -> 1.4.6
Date: Sun, 18 Nov 2018 20:32:01 +0000
Message-ID: <50619.c439723325@nixpkgs.nixlore.dev>
In-Reply-To: <50619@nixpkgs.nixlore.dev>
References: <50619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50619#issuecomment-439723325
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50619&attempt_id=a1904e9a-ee94-4570-aebd-188c51708c0f)

Attempted: python2Packages.django_hijack, python3Packages.django_hijack

Partial log (click to expand)
```

----------------------------------------------------------------------
Ran 34 tests in 3.317s

OK (SKIP=2)
 OK
Destroying test database for alias 'default' (':memory:')...
/build/source
/nix/store/rkzifnf6jiy4ivpwi1030dhiyzk8r06a-python2.7-django-hijack-2.1.9
/nix/store/gn57s6bagrmql412vzbi7l0gpqkk9dr3-python3.6-django-hijack-2.1.9
```
