From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulnix: 1.7 -> 1.7.1
Date: Mon, 23 Jul 2018 14:00:47 +0000
Message-ID: <44012.c407068049@nixpkgs.nixlore.dev>
In-Reply-To: <44012@nixpkgs.nixlore.dev>
References: <44012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44012#issuecomment-407068049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44012&attempt_id=c0dde671-19a2-45e1-9672-a500211554bd)

Attempted: vulnix

Partial log (click to expand)
```
100 39084  100 39084    0     0   131k      0 --:--:-- --:--:-- --:--:--  131k
copying path '/nix/store/2dryp8a8ngy4y4ngwwmd4qcfgd2xgw28-python3.6-zope.location-4.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/rhqqs1l434qad3n52q960qmyw995q876-python3.6-zope.testing-4.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/4pz4ybhrxgf581l1rxir19dhgq0qz4hw-python3.6-manuel-1.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/cclnc41fab1r3lqvhrv14sf8vc8kwsvh-python3.6-zc.lockfile-1.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/lahzp7gz6izaz98jq4ghzwdhsl71d4xs-python3.6-zope.testrunner-4.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/7ccf05s1pl1405wk9sd0w8ldzjyfkkri-python3.6-ZConfig-3.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/gvi6n8by04wzzflccw6i2p2dvp94mjp6-python3.6-ZODB-5.4.0' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/mfs82ms859qp55xm771i54iavaa2jsfr-vulnix-1.7.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/mfs82ms859qp55xm771i54iavaa2jsfr-vulnix-1.7.1.drv' failed
```
