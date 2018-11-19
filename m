From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.pelican: 3.7.1 -> 4.0.0
Date: Mon, 19 Nov 2018 04:42:53 +0000
Message-ID: <50669.c439770076@nixpkgs.nixlore.dev>
In-Reply-To: <50669@nixpkgs.nixlore.dev>
References: <50669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50669#issuecomment-439770076
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50669&attempt_id=22127853-bf63-40f9-94a7-3c830a05c60d)

Attempted: python36Packages.pelican

Partial log (click to expand)
```
WARNING: /nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6/lib/python3.6/importlib/_bootstrap.py:219: ImportWarning: can't resolve package from __spec__ or __package__, falling back on __name__ and __path__
  |   return f(*args, **kwds)
  |
.................................................................................................................ss........ssssssssssssssss............................................................................................................
----------------------------------------------------------------------
Ran 247 tests in 6.030s

OK (skipped=18)
cannot link '/nix/store/.links/120mwig9lqrlgzkjmvjdk0r4rlqxdkwwx13sf6ikxrn3y3xyx781' to '/nix/store/47i323bpcpaq5whkq6lic14hxb5c0sr5-python3.6-pelican-4.0.0/lib/python3.6/site-packages/pelican/themes/notmyidea/static/images/icons/aboutme.png': No space left on device
/nix/store/47i323bpcpaq5whkq6lic14hxb5c0sr5-python3.6-pelican-4.0.0
```
