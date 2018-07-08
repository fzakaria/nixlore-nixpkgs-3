From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkdocs: 0.17.4 -> 0.17.5
Date: Sun, 08 Jul 2018 06:14:26 +0000
Message-ID: <43184.c403265297@nixpkgs.nixlore.dev>
In-Reply-To: <43184@nixpkgs.nixlore.dev>
References: <43184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43184#issuecomment-403265297
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43184&attempt_id=ccb6de95-684a-4ecb-b0ff-76afb9f3d466)

Attempted: mkdocs

Partial log (click to expand)
```
trying https://github.com/mkdocs/mkdocs/archive/0.17.5.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   121    0   121    0     0    150      0 --:--:-- --:--:-- --:--:--   149
100 1787k  100 1787k    0     0   830k      0  0:00:02  0:00:02 --:--:-- 4443k
unpacking source archive /private/tmp/nix-build-source.drv-0/0.17.5.tar.gz
fixed-output derivation produced path '/nix/store/i3cdais30vimdqjkh7srinqkgh9jixck-source' with sha256 hash '1yfjf8aqqfnjcmnsr3l81hq90fgs31iypflkv3n4vgvbx0ajgrsw' instead of the expected hash '1l1dahpwqikmww3yx2m6j2134npk8vcikg9klsmpqjpza8nigwzw'
copying path '/nix/store/lgvjzzgm0b5a6jnvbpqsjkv3gmisfksd-python2.7-nose-exclude-0.5.0' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/n6h1n9hqd3lh576i3087891v787qvwqj-mkdocs-0.17.5.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/n6h1n9hqd3lh576i3087891v787qvwqj-mkdocs-0.17.5.drv' failed
```
