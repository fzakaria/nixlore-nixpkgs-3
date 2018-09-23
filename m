From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR18: apply upstream patches to fix nondeterministic build failures
Date: Sun, 23 Sep 2018 08:05:40 +0000
Message-ID: <47202.c423799331@nixpkgs.nixlore.dev>
In-Reply-To: <47202@nixpkgs.nixlore.dev>
References: <47202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47202#issuecomment-423799331
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47202&attempt_id=a210595b-b42a-48a2-83a4-6aec925cdae9)

Attempted: erlangR18

Partial log (click to expand)
```
                                 Dload  Upload   Total   Spent    Left  Speed
fixed-output derivation produced path '/nix/store/jf7z3w3d94xgvbp2n0rklglj9md4wf74-2f1a37f1011ff9d129bc35a6efa0ab937a2aa0e9.patch' with sha256 hash '0xfa6hzxh9d7qllkyidcgh57xrrx11w65y7s1hyg52alm06l6b9n' instead of the expected hash '19n9xskid4hgdswkf5g371fli0rf8ljkr3s6vdhhrpj9vyzb49nh'
100  1046    0  1046    0     0   6792      0 --:--:-- --:--:-- --:--:--  6792
fixed-output derivation produced path '/nix/store/pipyc4i96d9czd27c2zx50kmizpk5qvk-de8fe86f67591dd992bae33f7451523dab36e5bd.patch' with sha256 hash '1cj9fjhdng6yllajjm3gkk04ag9bwyb3n70hrb5nk6c292v8a45c' instead of the expected hash '0s3bmip9w3lp8rwhgx5m6b24lmny79l8qghscg0xkla5xkv6wl8f'
copying path '/nix/store/dj5fyl63nrzks40zy2601i772lxqjr4n-mesa-noglu-18.1.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/58x57p558inkagc41j7ray21pha1wnjn-libGL-1.0.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pk2q8p61bc3s59cn1bz99warizq0qw1l-glu-9.0.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/r8yw54krcjfqar7g6ss2cm9gix8sd5n8-libGLU-combined' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/6yv0xh07sm9llwyg8ddmy3skdqb5hfds-erlang-18.3.4.8.drv': 2 dependencies couldn't be built
error: build of '/nix/store/6yv0xh07sm9llwyg8ddmy3skdqb5hfds-erlang-18.3.4.8.drv' failed
```
